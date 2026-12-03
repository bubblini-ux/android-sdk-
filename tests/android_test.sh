#!/bin/sh
#
# POSIX test suite for scripts/android.sh.
#
# It installs tests/fake-adb.sh as `adb` on a throwaway PATH so the wrapper
# can be exercised with no device attached, then asserts on stdout, stderr,
# and exit status for every subcommand and error path.
#
# Run from anywhere:  sh tests/android_test.sh

set -u

# --- locate the repo and the script under test ------------------------------
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
repo=$(CDPATH= cd -- "$here/.." && pwd)
script="$repo/scripts/android.sh"

# --- sandbox: a bin dir holding our fake adb, first on PATH ------------------
work=$(mktemp -d "${TMPDIR:-/tmp}/android-test.XXXXXX") || exit 1
trap 'rm -rf "$work"' EXIT INT TERM
cp "$here/fake-adb.sh" "$work/adb"
chmod +x "$work/adb"
PATH="$work:$PATH"
export PATH
FAKE_ADB_LOG="$work/adb.log"
export FAKE_ADB_LOG

pass=0
fail=0
out="$work/out"
err="$work/err"

# run SUBCOMMAND ARGS... -> captures stdout ($out), stderr ($err), status ($st)
run() {
    : >"$FAKE_ADB_LOG"
    sh "$script" "$@" >"$out" 2>"$err"
    st=$?
}

ok()   { pass=$((pass + 1)); printf 'ok   - %s\n' "$1"; }
no()   { fail=$((fail + 1)); printf 'FAIL - %s\n' "$1"
         [ -n "${2:-}" ] && printf '       %s\n' "$2"; }

# assert_status NAME EXPECTED
assert_status() {
    if [ "$st" -eq "$2" ]; then ok "$1"
    else no "$1" "expected exit $2, got $st"; fi
}

# assert_stdout_has NAME NEEDLE
assert_stdout_has() {
    if grep -q -- "$2" "$out"; then ok "$1"
    else no "$1" "stdout missing: $2"; fi
}

# assert_stdout_lacks NAME NEEDLE
assert_stdout_lacks() {
    if grep -q -- "$2" "$out"; then no "$1" "stdout should not contain: $2"
    else ok "$1"; fi
}

# assert_stderr_has NAME NEEDLE
assert_stderr_has() {
    if grep -q -- "$2" "$err"; then ok "$1"
    else no "$1" "stderr missing: $2"; fi
}

# assert_stdout_lines NAME EXPECTED_COUNT
assert_stdout_lines() {
    got=$(wc -l <"$out" | tr -d ' ')
    if [ "$got" -eq "$2" ]; then ok "$1"
    else no "$1" "expected $2 lines, got $got"; fi
}

# ============================================================================
# usage / help
# ============================================================================
run
assert_status        'no args exits 2' 2
assert_stderr_has    'no args prints usage' 'Usage:'

run --help
assert_status        '--help exits 0' 0
assert_stdout_has    '--help prints usage' 'Usage:'

run -h
assert_status        '-h exits 0' 0

run bogus
assert_status        'unknown subcommand exits 2' 2
assert_stderr_has    'unknown subcommand prints usage' 'Usage:'

# ============================================================================
# devices
# ============================================================================
run devices
assert_status        'devices exits 0' 0
assert_stdout_has    'devices lists attached' 'List of devices attached'
assert_stdout_has    'devices shows emulator' 'emulator-5554'

run devices extra
assert_status        'devices rejects extra args' 2

# ============================================================================
# info
# ============================================================================
run info
assert_status        'info exits 0' 0
assert_stdout_has    'info shows sdk level' 'ro.build.version.sdk'

run info extra
assert_status        'info rejects extra args' 2

# ============================================================================
# users
# ============================================================================
run users
assert_status        'users exits 0' 0
assert_stdout_has    'users shows owner' 'UserInfo{0'
assert_stdout_has    'users shows work profile' 'UserInfo{10'

run users 0
assert_status        'users rejects extra args' 2

# ============================================================================
# props
# ============================================================================
run props
assert_status        'props exits 0' 0
assert_stdout_has    'props shows model' 'ro.product.model'
assert_stdout_lines  'props prints all four properties' 4

run props sdk
assert_status        'props with pattern exits 0' 0
assert_stdout_has    'props pattern keeps match' 'ro.build.version.sdk'
assert_stdout_lacks  'props pattern drops non-match' 'ro.product.model'

run props VERSION
assert_stdout_has    'props pattern is case-insensitive' 'ro.build.version.release'

run props a b
assert_status        'props rejects extra args' 2

# ============================================================================
# apkpath
# ============================================================================
run apkpath com.example.app
assert_status        'apkpath exits 0' 0
assert_stdout_has    'apkpath reports apk' 'com.example.app/base.apk'

run apkpath
assert_status        'apkpath requires a package' 2

run apkpath a b
assert_status        'apkpath rejects extra args' 2

# ============================================================================
# packages (filtering, sorting, user resolution, validation)
# ============================================================================
run packages all
assert_status        'packages all exits 0' 0
assert_stdout_lines  'packages all returns four' 4
assert_stdout_has    'packages all keeps google' 'com.google.android.gms'
assert_stdout_has    'packages all keeps cricket' 'com.cricket.ui'
# output must be sorted: com.android.settings sorts first
if [ "$(head -n1 "$out")" = 'com.android.settings' ]; then
    ok 'packages all is sorted'
else
    no 'packages all is sorted' "first line was $(head -n1 "$out")"
fi

run packages
assert_status        'packages defaults to all' 0
assert_stdout_lines  'packages (no filter) returns four' 4

run packages google
assert_status        'packages google exits 0' 0
assert_stdout_lines  'packages google returns one' 1
assert_stdout_has    'packages google filters to google' 'com.google.android.gms'

run packages motorola
assert_stdout_has    'packages motorola filters to motorola' 'com.motorola.ccc'
assert_stdout_lacks  'packages motorola drops google' 'com.google'

run packages cricket
assert_stdout_has    'packages cricket filters to cricket' 'com.cricket.ui'

run packages bogus
assert_status        'packages rejects unknown filter' 2

# explicit user id skips the get-current-user lookup
run packages google 10
assert_status        'packages with user id exits 0' 0
assert_stdout_has    'packages with user id still filters' 'com.google.android.gms'
if grep -q 'am get-current-user' "$FAKE_ADB_LOG"; then
    no 'explicit user id skips get-current-user' 'get-current-user was called'
else
    ok 'explicit user id skips get-current-user'
fi

# default user path resolves via get-current-user
run packages all
if grep -q 'am get-current-user' "$FAKE_ADB_LOG"; then
    ok 'default user path calls get-current-user'
else
    no 'default user path calls get-current-user' 'not called'
fi

run packages all abc
assert_status        'non-numeric user id exits 2' 2
assert_stderr_has    'non-numeric user id explains' 'numeric'

run packages all 10 extra
assert_status        'packages rejects too many args' 2

# ============================================================================
# summary
# ============================================================================
printf '\n%s passed, %s failed\n' "$pass" "$fail"
[ "$fail" -eq 0 ]
