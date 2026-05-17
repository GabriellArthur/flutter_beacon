## 0.1.0

* Initial release.
* `BeaconBuilder` — `build_runner` generator that scans source files and outputs `*.beacon.dart` alongside each presentation file.
* Auto-detects 50+ native Flutter interactive widgets (GestureDetector, InkWell, TextField, ListView, Switch, ElevatedButton, PageView, etc.) by their `ValueKey`.
* `BeaconWidget` — wraps any custom widget with a stable `ValueKey` for Maestro targeting.
* `@Beacon` annotation — screen-level documentation on Widget classes.
* Three-tier heuristic type inference: native catalog → `BeaconWidget` → PascalCase class name.
* `BeaconInfo.maestroHint` — pre-built Maestro YAML snippets for each detected action.
