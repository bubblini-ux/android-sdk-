# Android Debug Bridge

ADB runs a client and server on the host. The device-side daemon runs commands under the Android shell identity on a typical production device.

| Command | What to expect |
| --- | --- |
| `adb version` | Version of the host tools |
| `adb devices -l` | Connected targets and their states |
| `adb -s SERIAL shell id` | Shell identity on the selected target |
| `adb shell` | Interactive device shell. Enter `exit` to return. |

For `unauthorized`, unlock the device and approve the debugging prompt. For `offline`, reconnect and check the device list again. An empty list over USB is a reason to check USB debugging and try a data-capable cable.

[Android Developers ADB reference](https://developer.android.com/tools/adb)
