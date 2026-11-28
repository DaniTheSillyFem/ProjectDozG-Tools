#!/bin/bash

source "$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)/scripts/lib/common.sh"

APPLY_JDM_SPECIAL() {
    echo " "

    if [ "$#" -ne 1 ]; then
        echo -e "Usage: ${FUNCNAME[0]} <EXTRACTED_FIRM_DIR>"
        return 1
    fi
    SHOW_MODULE_PROP Mods jdm

	echo -e "Applying JDM device feature."

	local EXTRACTED_FIRM_DIR="$1"
	local ANDROID_VERSION=$(GET_PROP "$EXTRACTED_FIRM_DIR" "system" "ro.system.build.version.release")

	rm -rf "${EXTRACTED_FIRM_DIR}/system/system/priv-app/SamsungCamera"

    local SOURCE_DIR="${QT_DIR}/ProjectDozG/Mods/Apps/JDM_Camera_Files_Android_${ANDROID_VERSION}"
    if [ ! -d "$SOURCE_DIR" ]; then
        echo "- Local source not found: $SOURCE_DIR (skipping JDM camera files)"
        return 0
    fi

    cp -rfa "$SOURCE_DIR/." "${EXTRACTED_FIRM_DIR}/"
}

if [ "${BASH_SOURCE[0]}" = "$0" ]; then
    if [ "$#" -eq 0 ]; then
        echo "Usage: $0 <FUNCTION> [ARGS...]"
        echo "Functions: APPLY_JDM_SPECIAL"
        exit 1
    fi
    "$@"
fi
