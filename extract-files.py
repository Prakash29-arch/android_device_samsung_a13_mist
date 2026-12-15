#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils python3
#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-FileCopyrightText: 2026 Langsdorff
# SPDX-License-Identifier: Apache-2.0
#

from extract_utils.fixups_blob import (
    blob_fixup,
    blob_fixups_user_type,
)
from extract_utils.fixups_lib import (
    lib_fixups,
    lib_fixups_user_type,
)
import os
import re
import shutil
import sys

from extract_utils.main import (
    ExtractUtils,
    ExtractUtilsModule,
)

namespace_imports = [
    'device/samsung/s5e3830-common',
    'hardware/samsung',
    'hardware/samsung_slsi-linaro/exynos',
    'hardware/samsung_slsi-linaro/graphics',
]



def inline_mixer_gains(ctx, file, file_path, *args, **kwargs):
    # AOSP audio_route ignores <include>, so mixer_gains.xml was never loaded and
    # every gain-* path (earpiece DAC gain, mic ADC gain) was missing.
    # Paste the gains file in place of the <include> line instead.
    cands = [
        os.path.join(os.path.dirname(file_path), 'mixer_gains.xml'),
        os.path.join(os.path.dirname(__file__), '..', '..', '..', 'vendor', 'samsung',
                     'a13', 'proprietary', 'vendor', 'etc', 'mixer_gains.xml'),
    ]
    gains_path = next((c for c in cands if os.path.exists(c)), None)
    if gains_path is None:
        raise FileNotFoundError('mixer_gains.xml not found next to mixer_paths.xml')
    with open(gains_path, encoding='utf-8') as f:
        gains = f.read()
    body = re.search(r'<mixer>\s*(.*)</mixer>', gains, re.S).group(1).rstrip() + '\n'
    with open(file_path, encoding='utf-8') as f:
        paths = f.read()
    inc = '<include name="/vendor/etc/mixer_gains.xml" />'
    paths = paths.replace('\t' + inc + '\n', body).replace(inc, body)
    with open(file_path, 'w', encoding='utf-8') as f:
        f.write(paths)


blob_fixups: blob_fixups_user_type = {
    'vendor/lib/lib_SoundAlive_play_plus_ver400.so': blob_fixup()
        .add_needed('liblog.so'),
    'vendor/lib/libsensorlistener.so': blob_fixup()
        .replace_needed('libsensorndkbridge.so', 'libsensorndkbridge_sec.so'),
    'vendor/lib64/libcodec2_soft_ac4dec.so': blob_fixup()
        .replace_needed('libcodec2_soft_common.so', 'libcodec2_soft_common_sec.so'),
    'vendor/lib64/libcodec2_soft_eac3dec.so': blob_fixup()
        .replace_needed('libcodec2_soft_common.so', 'libcodec2_soft_common_sec.so'),
    'vendor/lib/soundfx/libaudioeffectoffload.so': blob_fixup()
        .replace_needed('libtinyalsa.so', 'libtinyalsa_sec.so'),
    'vendor/lib64/libsensorlistener.so': blob_fixup()
        .replace_needed('libsensorndkbridge.so', 'libsensorndkbridge_sec.so'),
    'vendor/lib64/soundfx/libaudioeffectoffload.so': blob_fixup()
        .replace_needed('libtinyalsa.so', 'libtinyalsa_sec.so'),
    'vendor/lib64/unihal_android.so': blob_fixup()
        .replace_needed('libsensorndkbridge.so', 'libsensorndkbridge_sec.so'),
    ('vendor/lib/libsensorndkbridge_sec.so', 'vendor/lib64/libsensorndkbridge_sec.so'): blob_fixup()
        .replace_needed('android.hardware.sensors-V2-ndk.so', 'android.hardware.sensors-V3-ndk.so'),
    'vendor/etc/init/android.hardware.security.keymint-service.samsung.rc': blob_fixup()
        .regex_replace('(?m)keymint-service$', 'keymint-service.samsung'),
    # drop back mic so camcorder falls back to builtin mic and uses camcorder-dualmic
    # include bluetooth and usb audio policy configurations
    'vendor/etc/audio_policy_configuration.xml': blob_fixup()
        .regex_replace('(?m)^[ \t]*<item>Built-In Back Mic</item>\n', '')
        .regex_replace('(?m)^[ \t]*<devicePort tagName="Built-In Back Mic"[\\s\\S]*?</devicePort>\n', '')
        .regex_replace(',Built-In Back Mic', '')
        .regex_replace(
            '(?m)^([ \\t]*)(<devicePort tagName="Bt Sco All" role="sink" type="AUDIO_DEVICE_OUT_BLUETOOTH_SCO_HEADSET">)',
            '\\1<devicePort tagName="Bt Sco" role="sink" type="AUDIO_DEVICE_OUT_BLUETOOTH_SCO">\\n'
            '\\1    <profile name="" format="AUDIO_FORMAT_PCM_16_BIT" samplingRates="48000" channelMasks="AUDIO_CHANNEL_OUT_STEREO" />\\n'
            '\\1</devicePort>\\n'
            '\\1\\2',
        )
        .regex_replace(
            '(?m)^([ \\t]*<route type="mix" sink=")(Bt Sco All" sources="primary-out,fast" />)',
            '\\1Bt Sco" sources="primary-out,fast" />\\n\\1\\2\\n\\1Bt Sco Carkit" sources="primary-out,fast" />',
        )
        .regex_replace(
            '(?m)^([ \\t]*<devicePort tagName="Aux Device Out")',
            '                <devicePort tagName="Bt Sco Carkit" role="sink" type="AUDIO_DEVICE_OUT_BLUETOOTH_SCO_CARKIT">\\n'
            '                    <profile name="" format="AUDIO_FORMAT_PCM_16_BIT" samplingRates="48000" channelMasks="AUDIO_CHANNEL_OUT_STEREO" />\\n'
            '                </devicePort>\\n\\1',
        )
        .regex_replace(
            '    </modules>',
            '        <xi:include href="bluetooth_audio_policy_configuration.xml" />\n'
            '        <xi:include href="usb_audio_policy_configuration.xml" />\n'
            '    </modules>',
        ),
    # route call txse output to ap capture for generic-ims and keep oem txse enabled during calls
    'vendor/etc/mixer_paths.xml': blob_fixup()
        .regex_replace(
            '(<ctl name="ABOX MCD_LBEFF_A" value="None" />)',
            '\\1\n\t<ctl name="ABOX OEM PROCESS" value="1" />',
        )
        .regex_replace(
            '(<path name="route-txse-to-vpcmindai3" />\n\t\t)<path name="route-wdma4-to-vpcmindai0" />',
            '\\1<path name="route-txse-chmatcher-to-vpcmindai0" />',
        )
        .regex_replace(
            '(<ctl name="ABOX OEM NXP Mode" value="1" />)',
            '\\1\n\t\t<ctl name="ABOX OEM PROCESS" value="0" />',
        )
        .call(inline_mixer_gains),
    # the camera hal never restores emstune if it dies with a session open
    'vendor/etc/init/vendor.samsung.hardware.camera.provider-service_64.rc': blob_fixup()
        .regex_replace('(?m)^(    task_profiles .*)$', '\\1\n    onrestart write /sys/devices/platform/ems/emstune/req_mode 0'),
    # fallback for ro.build.version.oneui is 60100 instead of 0 (3 matches)
    'vendor/lib64/libsec-ril-impl.so': blob_fixup()
        .sig_replace('00 A4 2E 91 E1 03 1F 2A', '00 A4 2E 91 81 58 9D 52')
        .sig_replace('00 A4 2E 91 E1 03 1F 2A', '00 A4 2E 91 81 58 9D 52')
        .sig_replace('00 A4 2E 91 E1 03 1F 2A', '00 A4 2E 91 81 58 9D 52'),
    # keep the a13 service groups, there is no cbd 5g or DIAG daemon to restart
    'vendor/etc/init/vendor.samsung.rilchip.slsi.rc': blob_fixup()
        .regex_replace('(?m)^(    group radio .*)$', '\\1 oem_2901 drmrpc net_admin')
        .regex_replace('(?m)^    onrestart restart (cpboot-daemon5g|DIAG-daemon)\n', ''),
    # skip the verify callback logging that reads the X509 struct layout directly
    'vendor/bin/hw/gpsd': blob_fixup()
        .binary_regex_replace(b'\x88\x02\x40\xf9\x76\x03\x40\xf9\x00\x01\x40\xf9', b'\x2b\x00\x00\x14\x76\x03\x40\xf9\x00\x01\x40\xf9'),
    'vendor/lib64/libcsc_sec.so': blob_fixup()
        .replace_needed('libexynosscaler.so', 'libexynosscaler_sec.so'),
    'vendor/lib64/libexynoscamera3.so': blob_fixup()
        .replace_needed('libcsc.so', 'libcsc_sec.so')
        .replace_needed('libhwjpeg.so', 'libhwjpeg_sec.so'),
    'vendor/lib64/hw/camera.s5e3830.so': blob_fixup()
        .replace_needed('libhwjpeg.so', 'libhwjpeg_sec.so'),
    'vendor/lib64/libscaler_hw.unifunc.so': blob_fixup()
        .replace_needed('libcsc.so', 'libcsc_sec.so'),
    ('vendor/bin/tzdaemon', 'vendor/bin/tzts_daemon'): blob_fixup()
        .replace_needed('libuuid.so', 'libext2_uuid.so'),
}  # fmt: skip

def lib_fixup_vendor_suffix(lib: str, partition: str, *args, **kwargs):
    return f'{lib}_{partition}' if partition == 'vendor' else None


def lib_fixup_sec_suffix(lib: str, partition: str, *args, **kwargs):
    return f'{lib}_sec' if partition == 'vendor' else None


lib_fixups: lib_fixups_user_type = {
    **lib_fixups,
    (
        'libaudioroute',
        'libcsc',
        'libexynosscaler',
        'libhwjpeg',
        'libsensorndkbridge',
        'libtinyalsa',
    ): lib_fixup_sec_suffix,
    (
        'libomp',
    ): lib_fixup_vendor_suffix,
}

module = ExtractUtilsModule(
    'a13',
    'samsung',
    namespace_imports=namespace_imports,
    lib_fixups=lib_fixups,
    blob_fixups=blob_fixups,
)

# Hand fixed or known good in the A14 vendor tree, the extraction source has the stock copies
A14_FILES = (
    'vendor/etc/audio_policy_configuration.xml',
    'vendor/lib/libsensorndkbridge_sec.so',
    'vendor/lib64/libsensorndkbridge_sec.so',
)

if __name__ == '__main__':
    utils = ExtractUtils.device(module)
    utils.run()
    if not any(a in sys.argv for a in ('--regenerate_makefiles', '-r')):
        root = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..'))
        for f in A14_FILES:
            src = os.path.join(root, 'vendor/samsung/a14/proprietary', f)
            if os.path.isfile(src):
                shutil.copy2(
                    src,
                    os.path.join(root, 'vendor/samsung/a13/proprietary', f),
                )
