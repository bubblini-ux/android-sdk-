# Options and their scope

```sh
adb -s SERIAL shell pm list packages --user 0 -3
```

| Option | Parsed by | Effect |
| --- | --- | --- |
| `-s SERIAL` | Host ADB | Select the target |
| `--user 0` | Device package manager | Select Android user 0 |
| `-3` | Device package manager | List third-party packages |

Use `adb help` for host options and `adb shell pm help` for package manager options exposed by the target build.
