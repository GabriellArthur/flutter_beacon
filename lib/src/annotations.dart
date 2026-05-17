/// Semantic type of a UI component.
enum BeaconType {
  /// Tappable element that triggers an action.
  button,

  /// Scrollable list of items (ListView, GridView, etc.).
  list,

  /// Swipeable paged view (PageView).
  pageView,

  /// Text input field.
  textField,

  /// Card or container that may be tapped.
  card,

  /// A full page or route.
  screen,

  /// Modal, bottom sheet, or dialog.
  modal,

  /// Badge, chip, or status indicator (not interactive).
  badge,

  /// Navigation tab or bottom bar item.
  tab,

  /// Toggle, switch, checkbox, or radio.
  toggle,

  /// Scrollable area without a specific list structure.
  scrollable,

  /// Any component that doesn't fit the above categories.
  other,
}

/// Interactions this component supports.
enum BeaconAction {
  /// Can be tapped / pressed.
  tap,

  /// Can receive text input.
  input,

  /// Reveals more content when scrolled vertically.
  scroll,

  /// Can be long-pressed.
  longPress,

  /// Can be swiped horizontally (dismiss, page change).
  swipe,

  /// Visibility / existence can be asserted.
  assertVisible,
}

/// Optional annotation for Widget CLASSES to provide screen-level documentation.
///
/// For instance-level tracking, use [BeaconWidget] instead.
///
/// ```dart
/// @Beacon(
///   description: 'Login screen — email + password form',
///   type: BeaconType.screen,
/// )
/// class LoginPage extends StatefulWidget { ... }
/// ```
class Beacon {
  final String description;
  final BeaconType type;
  final List<BeaconAction>? actions;
  final String? id;

  const Beacon({
    required this.description,
    required this.type,
    this.actions,
    this.id,
  });
}
