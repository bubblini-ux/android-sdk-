#!/bin/sh
#
# Fake `adb` used by the test suite. It is copied to a temporary directory
# as `adb`, placed first on PATH, and returns deterministic, illustrative
# output so android.sh can be exercised without a real device.
#
# Every invocation is appended to $FAKE_ADB_LOG (when set) so tests can
# assert on the exact arguments android.sh passed through.

if [ -n "${FAKE_ADB_LOG:-}" ]; then
    printf '%s\n' "$*" >>"$FAKE_ADB_LOG"
fi

case "$1" in
    devices)
        printf '%s\n' \
            'List of devices attached' \
            'emulator-5554          device product:sdk_gphone model:Pixel_Test'
        ;;
    shell)
        shift
        case "$1" in
            am)
                # android.sh calls: adb shell am get-current-user
                echo 0
                ;;
            pm)
                shift
                case "$1 $2" in
                    'list packages')
                        printf '%s\n' \
                            'package:com.motorola.ccc' \
                            'package:com.google.android.gms' \
                            'package:com.android.settings' \
                            'package:com.cricket.ui'
                        ;;
                    'list users')
                        printf '%s\n' \
                            'Users:' \
                            '	UserInfo{0:Owner:c13} running' \
                            '	UserInfo{10:Work profile:1030} running'
                        ;;
                    'path '*)
                        echo "package:/data/app/$2/base.apk"
                        ;;
                    *)
                        echo "fake-adb: unsupported pm call: $*" >&2
                        exit 9
                        ;;
                esac
                ;;
            getprop)
                printf '%s\n' \
                    '[ro.product.model]: [Pixel Test]' \
                    '[ro.build.version.release]: [16]' \
                    '[ro.build.version.sdk]: [36]' \
                    '[ro.build.version.security_patch]: [2026-01-05]'
                ;;
            *)
                # The `info` subcommand sends a small shell program as a single
                # argument. Emulate the properties it would print.
                printf '%s\n' \
                    'ro.product.model: Pixel Test' \
                    'ro.build.version.release: 16' \
                    'ro.build.version.sdk: 36' \
                    'ro.build.version.security_patch: 2026-01-05'
                ;;
        esac
        ;;
    *)
        echo "fake-adb: unsupported call: $*" >&2
        exit 9
        ;;
esac
