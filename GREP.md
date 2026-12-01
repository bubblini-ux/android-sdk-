# Filter command output with grep

```sh
adb shell pm list packages | grep -F 'package:com.google.'
```

The host searches each line for the literal substring. Single quotes preserve the pattern and `-F` treats dots literally. Exit status 1 from `grep` means zero matches, so check the unfiltered command if the result surprises you.

[Sort and compare](SORT.md)
