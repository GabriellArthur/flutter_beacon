/// flutter_beacon — automatic E2E UI mapping for AI-assisted testing.
///
/// ## How it works
///
/// The `build_runner` builder scans your presentation layer and generates
/// `*.beacon.dart` files describing every interactive widget it finds.
/// Claude reads these files before writing Maestro E2E flows.
///
/// ## Three ways a widget gets tracked:
///
/// **1. Native Flutter widgets — just add a ValueKey:**
/// ```dart
/// GestureDetector(
///   key: const ValueKey('profile_avatar_tap'),
///   onTap: _openProfile,
///   child: ...,
/// )
/// ```
/// Supported: GestureDetector, InkWell, TextField, ListView, Switch,
/// ElevatedButton, PageView, Slider, Checkbox, DropdownButton, and 50+ more.
///
/// **2. BeaconWidget — for custom components:**
/// ```dart
/// BeaconWidget(
///   id: 'radar_card_123',
///   description: 'Radar alert card — tap for details, swipe to dismiss',
///   type: BeaconType.card,
///   actions: [BeaconAction.tap, BeaconAction.swipe],
///   child: RadarCard(radar: radar),
/// )
/// ```
///
/// **3. @Beacon annotation — for screen-level documentation:**
/// ```dart
/// @Beacon(
///   description: 'Login screen with email + password',
///   type: BeaconType.screen,
/// )
/// class LoginPage extends StatefulWidget { ... }
/// ```
///
/// ## Regenerate:
/// ```sh
/// flutter pub run build_runner build
/// ```
library flutter_beacon_widget_extension;

export 'src/annotations.dart';
export 'src/beacon_info.dart';
export 'src/beacon_widget.dart';
