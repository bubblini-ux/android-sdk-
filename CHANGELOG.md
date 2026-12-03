# Changelog

## Unreleased

- Added a quick start and a read-only device inventory lab.
- Added references for Android releases, ADB, package management, shell utilities, and connectivity.
- Added an index and upstream documentation links.
- Added `users`, `props [PATTERN]`, and `apkpath PACKAGE` subcommands to `scripts/android.sh`.
- Added a POSIX test suite (`tests/`) that stubs `adb` and covers every subcommand and error path.
- Added a Termux-friendly build runner (`scripts/build.sh`) and `Makefile` with syntax, lint, test, and markdown-link stages, documented in [Build and tests](BUILD.md).
