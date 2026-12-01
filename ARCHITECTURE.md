# Android architecture

| Layer | Role |
| --- | --- |
| Apps | Run with app identities and use framework APIs |
| Framework and system services | Provide APIs and manage shared resources such as packages |
| Native components and HALs | Implement platform services and interfaces to device hardware |
| Linux kernel | Handles processes, memory, and drivers |

When you run `adb shell pm list packages`, ADB delivers a command to the device shell and the package manager queries Android's package service.

[AOSP architecture overview](https://source.android.com/docs/core/architecture)
