#!/bin/sh

usage() {
    cat <<'HELP'
Usage:
  sh scripts/android.sh devices
  sh scripts/android.sh info
  sh scripts/android.sh packages [all|google|motorola|cricket] [USER_ID]

Set ANDROID_SERIAL to select a device when multiple targets are connected.
Packages uses the foreground Android user unless USER_ID is provided.
HELP
}

invalid_usage() {
    usage >&2
    exit 2
}

[ "$#" -gt 0 ] || invalid_usage

case "$1" in
    -h|--help)
        usage
        ;;
    devices)
        [ "$#" -eq 1 ] || invalid_usage
        adb devices -l
        ;;
    info)
        [ "$#" -eq 1 ] || invalid_usage
        adb shell 'for prop in ro.product.model ro.build.version.release ro.build.version.sdk ro.build.version.security_patch; do
            printf "%s: " "$prop"
            getprop "$prop"
        done'
        ;;
    packages)
        [ "$#" -le 3 ] || invalid_usage
        case "${2-all}" in
            all) prefix='' ;;
            google|motorola|cricket) prefix="com.$2." ;;
            *) invalid_usage ;;
        esac

        if [ "$#" -eq 3 ]; then
            user_id=$3
        else
            user_id=$(adb shell am get-current-user) || exit "$?"
        fi
        case "$user_id" in
            ''|*[!0-9]*)
                printf '%s\n' 'Expected a numeric Android user ID.' >&2
                exit 2
                ;;
        esac

        packages=$(adb shell pm list packages --user "$user_id") || exit "$?"
        printf '%s\n' "$packages" |
            awk -v prefix="$prefix" '
                /^package:/ {
                    sub(/^package:/, "")
                    sub(/\r$/, "")
                    if (index($0, prefix) == 1 || prefix == "") print
                }
            ' |
            LC_ALL=C sort
        ;;
    *)
        invalid_usage
        ;;
esac
