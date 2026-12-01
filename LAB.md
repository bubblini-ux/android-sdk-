# Lab 01 · Inventory one Android device

Use one authorized device or emulator. If multiple targets are connected, add `-s SERIAL` after each `adb`.

```sh
adb devices -l
adb shell getprop ro.product.model
adb shell getprop ro.build.version.release
adb shell getprop ro.build.version.sdk
adb shell am get-current-user
adb shell pm list packages -3
```

The OS release and SDK level are distinct values. The package list uses `package:` prefixes and can be empty. To associate the package list with the user ID reported above, rerun the last command with `--user USER_ID`, replacing `USER_ID` with that number.

## Record your result

| Field | Observation |
| --- | --- |
| Device model | |
| Android release and SDK level | |
| Build or security patch, if relevant | |
| User ID | |
| Command and redacted output | |
| What differed from expectations | |

Share only the relevant excerpt. Remove serials, account details, and any private app names.

[Properties](PROP.md) · [Package manager](PM.md) · [Android users](USER.md)
