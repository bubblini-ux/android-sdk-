#!/bin/sh
#
# Build / check runner for the Android Field Guide.
#
# There is nothing to compile here: the "build" verifies that the shell
# helpers are sound and the guide links to pages that exist. It is written
# in POSIX sh so it runs the same under Termux (dash/busybox) as on a
# developer machine, and it depends only on sh, awk, grep, and sort.
#
# Usage:
#   sh scripts/build.sh            # run every stage
#   sh scripts/build.sh syntax     # only the stage named
#   sh scripts/build.sh lint
#   sh scripts/build.sh test
#   sh scripts/build.sh links
#
# Exit status is non-zero if any stage fails.

set -u

repo=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$repo" || exit 1

status=0
step() { printf '\n==> %s\n' "$1"; }
fail() { printf 'FAIL: %s\n' "$1" >&2; status=1; }

# --- shell scripts we own ---------------------------------------------------
shell_scripts() {
    find scripts tests -name '*.sh' -type f 2>/dev/null | LC_ALL=C sort
}

# --- syntax: parse every script without executing it ------------------------
stage_syntax() {
    step 'syntax (sh -n)'
    for s in $(shell_scripts); do
        if sh -n "$s"; then
            printf '  ok   %s\n' "$s"
        else
            fail "syntax error in $s"
        fi
    done
}

# --- lint: shellcheck when present, otherwise announce the skip -------------
stage_lint() {
    step 'lint (shellcheck)'
    if command -v shellcheck >/dev/null 2>&1; then
        for s in $(shell_scripts); do
            if shellcheck -s sh "$s"; then
                printf '  ok   %s\n' "$s"
            else
                fail "shellcheck reported issues in $s"
            fi
        done
    else
        printf '  skip - shellcheck not installed (pkg install shellcheck)\n'
    fi
}

# --- test: the android.sh behaviour suite -----------------------------------
stage_test() {
    step 'test (tests/android_test.sh)'
    if sh tests/android_test.sh; then
        :
    else
        fail 'test suite reported failures'
    fi
}

# --- links: every relative *.md link must point at a file that exists -------
stage_links() {
    step 'links (markdown cross-references)'
    broken=0
    checked=0
    for md in *.md; do
        [ -f "$md" ] || continue
        # Pull the target out of every ](target) link, then keep only
        # relative .md targets (drop http(s): links and #anchors).
        targets=$(
            grep -o '](\([^)]*\))' "$md" 2>/dev/null |
                sed 's/^](//; s/)$//' |
                sed 's/#.*$//' |
                grep -v '^[a-z][a-z0-9+.-]*://' |
                grep '\.md$' |
                LC_ALL=C sort -u
        )
        for t in $targets; do
            checked=$((checked + 1))
            if [ ! -f "$t" ]; then
                fail "$md links to missing $t"
                broken=$((broken + 1))
            fi
        done
    done
    printf '  checked %s markdown links, %s broken\n' "$checked" "$broken"
}

run_stage() {
    case "$1" in
        syntax) stage_syntax ;;
        lint)   stage_lint ;;
        test)   stage_test ;;
        links)  stage_links ;;
        *)
            printf 'Unknown stage: %s\n' "$1" >&2
            printf 'Stages: syntax lint test links\n' >&2
            exit 2
            ;;
    esac
}

if [ "$#" -gt 0 ]; then
    for stage in "$@"; do
        run_stage "$stage"
    done
else
    stage_syntax
    stage_lint
    stage_test
    stage_links
fi

printf '\n'
if [ "$status" -eq 0 ]; then
    printf 'BUILD OK\n'
else
    printf 'BUILD FAILED\n'
fi
exit "$status"
