# Build properties

| Property | Meaning |
| --- | --- |
| `ro.product.manufacturer` | Build-reported manufacturer |
| `ro.product.model` | Build-reported device model |
| `ro.build.version.release` | Android release string |
| `ro.build.version.sdk` | Framework API level |
| `ro.build.version.security_patch` | Build-reported security patch level |

Query an individual value with `adb shell getprop PROPERTY`. An empty line can indicate a missing property. Use the model and build together when recording an OEM-specific finding.

The [repo helper](SHELL.md#shortcuts-from-the-repo) dumps every property with `sh scripts/android.sh props`, or filters to a case-insensitive pattern with `sh scripts/android.sh props version`.
