# Android Field Guide

A hands-on reference for inspecting Android devices with ADB and Termux. Start with a device or emulator you control, learn what the shell can tell you, and record observations you can reproduce.

## Quick start

1. Install [Android SDK Platform-Tools](https://developer.android.com/tools/releases/platform-tools) on your computer, or use the Termux setup in [Shell](SHELL.md).
2. Enable developer options and USB debugging on your test device. Connect it and approve the debugging prompt. For wireless debugging, follow [Wi-Fi](WIFI.md).
3. Confirm the connection and read the Android version.

   ```sh
   adb devices -l
   adb shell getprop ro.build.version.release
   adb shell getprop ro.build.version.sdk
   ```

If ADB reports more than one device, choose the target with `adb -s SERIAL shell …`. Keep serial numbers out of shared notes. See [ADB](ADB.md) for connection troubleshooting.

## Where to go next

| I want to… | Start here |
| --- | --- |
| Run a short, read-only inspection | [First device lab](LAB.md) |
| Inventory apps for a particular profile | [Shell shortcuts](SHELL.md#shortcuts-from-the-repo), [package manager](PM.md), and [Android users](USER.md) |
| Compare Android versions and OEM builds | [Android versions](ANDROID.md) and [Motorola](MOTOROLA.md) |
| Understand cellular setup | [SIM](SIM.md) and [eSIM](ESIM.md) |
| Find every guide and upstream reference | [Index](INDEX.md) and [Resources](RESOURCES.md) |

To contribute a finding, include the device model, Android version, command, and a redacted excerpt. See the [lab template](LAB.md) and [code of conduct](CODE_OF_CONDUCT.md).
