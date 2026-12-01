# Package manager

```sh
adb shell pm list packages -3
adb shell pm list packages -s
adb shell pm list packages --user 0
adb shell pm path com.example.app
```

Use `-3` for third-party packages and `-s` for system packages. Replace `com.example.app` with an installed package name. A package can have multiple APK paths because Android supports split APKs. User 0 is an example. Check [Android users](USER.md) to select the profile relevant to your observation.

[ADB package manager reference](https://developer.android.com/tools/adb#pm)
