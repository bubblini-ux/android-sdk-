# Google package inventory

```sh
adb shell pm list packages | grep -F 'package:com.google.'
```

This searches for one package-name prefix. The inventory can vary between a Google-certified device build and an AOSP emulator image. Record the device model, build, Android user, and exact package name before drawing conclusions about the installed software.

[Package manager](PM.md) · [Filter output](GREP.md)
