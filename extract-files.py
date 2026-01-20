#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils:../../../hardware/ayn/extract-utils-ext python3
#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

from extract_utils.extract_misc import ExtractRenameSuperToExtVolumeName
from extract_utils.main import (
    ExtractUtils,
    ExtractUtilsModule,
)

namespace_imports = [
    'vendor/ayn/sxr2130p-common',
]

extract_fns = [
    ExtractRenameSuperToExtVolumeName(),
]

module = ExtractUtilsModule(
    'thorlite',
    'ayn',
    namespace_imports=namespace_imports,
    extract_fns=extract_fns,
)

if __name__ == '__main__':
    utils = ExtractUtils.device_with_common(
        module, 'sxr2130p-common', 'ayn'
    )
    utils.run()
