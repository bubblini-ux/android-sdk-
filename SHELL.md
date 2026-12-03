# Shell and Termux

Termux gives you a local shell on Android. Commands after `adb shell` run in the target device's shell, which has a different identity, environment, and toolset.

```sh
# In Termux
pkg install android-tools
adb version

# Compare local and device-side identities
id
adb shell id
```

A pipeline outside quotes runs on the host. For example, in `adb shell pm list packages | sort`, the device lists packages and the host sorts the result.

## Shortcuts from the repo

Run the helper from the repository root after connecting a target.

```sh
sh scripts/android.sh devices
sh scripts/android.sh info
sh scripts/android.sh users
sh scripts/android.sh props
sh scripts/android.sh props version
sh scripts/android.sh apkpath com.android.settings
sh scripts/android.sh packages motorola
sh scripts/android.sh packages google 10
```

Use `all`, `cricket`, `google`, or `motorola` to choose the package inventory. The optional user ID selects a profile. `users` lists the device's Android users and profiles ([Android users](USER.md)). `props` prints every system property, or only those matching a case-insensitive pattern ([properties](PROP.md)). `apkpath` reports the APK paths for an installed package ([package manager](PM.md)). Set `ANDROID_SERIAL` for commands that need to address a specific connected device.

The helper is verified by a test suite that stubs `adb`, so you can change it with confidence. See [Build and tests](BUILD.md).

For frequent use, you can add these aliases to `~/.zshrc`. Replace the example repository path with your checkout path.

```sh
alias ad='adb devices -l'
alias ash='adb shell'
alias af='sh "/path/to/android-sdk-/scripts/android.sh"'
```

[Termux project](https://github.com/termux/termux-app) · [ADB](ADB.md)
