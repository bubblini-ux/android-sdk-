# Motorola package inventory

```sh
adb shell pm list packages | grep -F 'package:com.motorola.'
```

This searches for one package-name prefix. Package availability can vary by model, region, and carrier build. Record the device model, build, Android user, and exact package name before drawing conclusions about the installed software.

[Package manager](PM.md) · [Filter output](GREP.md)
