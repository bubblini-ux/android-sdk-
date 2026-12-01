# Sort command output

```sh
adb shell pm list packages | LC_ALL=C sort
```

Run the same package query for each device and user, then sort each result before comparing. `LC_ALL=C` gives consistent byte ordering across hosts. Keep the original query alongside the output so you can reproduce the comparison.

[Filter output](GREP.md)
