# Cricket package inventory

```sh
adb shell pm list packages | grep -F 'package:com.cricket.'
```

This searches for one package-name prefix. A carrier build can use additional package namespaces. Record the device model, build, Android user, and exact package name before drawing conclusions about the installed software.

[Package manager](PM.md) · [Filter output](GREP.md)
