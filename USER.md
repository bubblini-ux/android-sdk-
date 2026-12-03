# Android users and profiles

Package installation and availability can vary by Android user. A work profile can have a separate user ID and app inventory.

```sh
adb shell pm list users
adb shell am get-current-user
adb shell pm list packages --user 0
```

Replace `0` with the user ID you intend to inspect. The foreground user and a managed profile can have different IDs.

The [repo helper](SHELL.md#shortcuts-from-the-repo) wraps the first two commands as `sh scripts/android.sh users` and resolves the foreground user for `packages`.
