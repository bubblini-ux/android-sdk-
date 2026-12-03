# Build and tests

This guide ships no compiled artifact. The "build" checks that the shell
helpers under [`scripts/`](scripts) are sound and that the Markdown pages link
to files that exist. Everything is POSIX `sh`, so the same commands run on a
developer machine and inside [Termux](SHELL.md) with only `sh`, `awk`, `grep`,
and `sort`.

## Run it

```sh
make            # syntax + lint + tests + link check
make test       # the android.sh behaviour suite only
make lint       # shellcheck, if it is installed
make syntax     # parse every shell script with sh -n
make links      # verify markdown cross-references resolve
```

No `make`? Call the runner directly, including from Termux:

```sh
sh scripts/build.sh          # every stage
sh scripts/build.sh test     # a single stage
```

## Stages

| Stage | What it does |
| --- | --- |
| syntax | Parses each script in `scripts/` and `tests/` with `sh -n`. |
| lint | Runs `shellcheck -s sh` when present; skips with a note otherwise (`pkg install shellcheck` on Termux). |
| test | Runs [`tests/android_test.sh`](tests/android_test.sh). |
| links | Checks that every relative `*.md` link in the guide points to a file that exists. |

## How the tests work

`scripts/android.sh` only wraps `adb`, so no device is required. The suite
copies [`tests/fake-adb.sh`](tests/fake-adb.sh) onto a throwaway `PATH` as
`adb`, which returns deterministic, illustrative output and logs the arguments
it received. Each case then asserts on standard output, standard error, and
exit status for one subcommand or error path — argument validation, package
filtering and sorting, user-ID resolution, and the `users`, `props`, and
`apkpath` features.

When you add a subcommand to the helper, add a matching case to
`tests/android_test.sh` (and teach `tests/fake-adb.sh` any new `adb` call it
makes) so the behaviour stays covered.

[Shell and Termux](SHELL.md) · [Index](INDEX.md)
