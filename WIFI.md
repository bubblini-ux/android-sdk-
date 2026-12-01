# Wireless debugging

For a supported device running Android 11 or later, put the host and device on the same Wi-Fi network. Open **Developer options → Wireless debugging → Pair device with pairing code**. Replace the address below with the pairing address displayed in that dialog.

```sh
adb pair HOST:PAIRING_PORT
adb devices -l
```

Enter the displayed code when prompted. If the device pairs but does not appear automatically, use the address and port on the main Wireless debugging screen with `adb connect HOST:DEBUG_PORT`. Pairing and connection can use different ports. Turn off Wireless debugging after the session if you enabled it for the lab.

[Android Developers wireless debugging guide](https://developer.android.com/tools/adb#connect-to-a-device-over-wi-fi)
