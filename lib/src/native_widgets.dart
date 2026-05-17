import 'annotations.dart';

/// Metadata for a natively tracked Flutter widget.
class NativeWidgetMeta {
  const NativeWidgetMeta({
    required this.type,
    required this.actions,
    required this.description,
  });

  final BeaconType type;
  final List<BeaconAction> actions;

  /// Default description prefix used when no explicit description is available.
  /// The key name is appended to make it human-readable.
  final String description;
}

/// All Flutter native (and commonly used) interactive widgets that are
/// auto-detected by the beacon builder when they have a [ValueKey].
///
/// Widgets listed here do NOT need a [BeaconWidget] wrapper or [@Beacon] annotation.
const nativeWidgetCatalog = <String, NativeWidgetMeta>{
  // ── Gesture / tap ─────────────────────────────────────────────────────────
  'GestureDetector': NativeWidgetMeta(
    type: BeaconType.button,
    actions: [BeaconAction.tap, BeaconAction.longPress, BeaconAction.swipe, BeaconAction.assertVisible],
    description: 'Gesture detector',
  ),
  'InkWell': NativeWidgetMeta(
    type: BeaconType.button,
    actions: [BeaconAction.tap, BeaconAction.longPress, BeaconAction.assertVisible],
    description: 'Tappable ink area',
  ),
  'InkResponse': NativeWidgetMeta(
    type: BeaconType.button,
    actions: [BeaconAction.tap, BeaconAction.longPress, BeaconAction.assertVisible],
    description: 'Tappable ink response',
  ),
  'MouseRegion': NativeWidgetMeta(
    type: BeaconType.other,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Mouse / pointer region',
  ),

  // ── Material buttons ───────────────────────────────────────────────────────
  'ElevatedButton': NativeWidgetMeta(
    type: BeaconType.button,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Elevated button',
  ),
  'TextButton': NativeWidgetMeta(
    type: BeaconType.button,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Text button',
  ),
  'OutlinedButton': NativeWidgetMeta(
    type: BeaconType.button,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Outlined button',
  ),
  'FilledButton': NativeWidgetMeta(
    type: BeaconType.button,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Filled button',
  ),
  'FilledButton.tonal': NativeWidgetMeta(
    type: BeaconType.button,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Filled tonal button',
  ),
  'IconButton': NativeWidgetMeta(
    type: BeaconType.button,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Icon button',
  ),
  'FloatingActionButton': NativeWidgetMeta(
    type: BeaconType.button,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Floating action button',
  ),
  'FloatingActionButton.extended': NativeWidgetMeta(
    type: BeaconType.button,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Extended FAB',
  ),
  'DropdownButton': NativeWidgetMeta(
    type: BeaconType.button,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Dropdown selector',
  ),
  'PopupMenuButton': NativeWidgetMeta(
    type: BeaconType.button,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Popup menu button',
  ),
  'MenuAnchor': NativeWidgetMeta(
    type: BeaconType.button,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Menu anchor',
  ),
  'SegmentedButton': NativeWidgetMeta(
    type: BeaconType.button,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Segmented button',
  ),

  // ── Chips (all tappable) ──────────────────────────────────────────────────
  'ActionChip': NativeWidgetMeta(
    type: BeaconType.button,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Action chip',
  ),
  'ChoiceChip': NativeWidgetMeta(
    type: BeaconType.toggle,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Choice chip',
  ),
  'FilterChip': NativeWidgetMeta(
    type: BeaconType.toggle,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Filter chip',
  ),
  'InputChip': NativeWidgetMeta(
    type: BeaconType.button,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Input chip',
  ),

  // ── Cupertino buttons ─────────────────────────────────────────────────────
  'CupertinoButton': NativeWidgetMeta(
    type: BeaconType.button,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Cupertino button',
  ),

  // ── Text input ────────────────────────────────────────────────────────────
  'TextField': NativeWidgetMeta(
    type: BeaconType.textField,
    actions: [BeaconAction.tap, BeaconAction.input, BeaconAction.assertVisible],
    description: 'Text input field',
  ),
  'TextFormField': NativeWidgetMeta(
    type: BeaconType.textField,
    actions: [BeaconAction.tap, BeaconAction.input, BeaconAction.assertVisible],
    description: 'Text form field',
  ),
  'CupertinoTextField': NativeWidgetMeta(
    type: BeaconType.textField,
    actions: [BeaconAction.tap, BeaconAction.input, BeaconAction.assertVisible],
    description: 'Cupertino text field',
  ),
  'CupertinoSearchTextField': NativeWidgetMeta(
    type: BeaconType.textField,
    actions: [BeaconAction.tap, BeaconAction.input, BeaconAction.assertVisible],
    description: 'Cupertino search field',
  ),
  'SearchBar': NativeWidgetMeta(
    type: BeaconType.textField,
    actions: [BeaconAction.tap, BeaconAction.input, BeaconAction.assertVisible],
    description: 'Search bar',
  ),

  // ── Scrollable lists ──────────────────────────────────────────────────────
  'ListView': NativeWidgetMeta(
    type: BeaconType.list,
    actions: [BeaconAction.scroll, BeaconAction.assertVisible],
    description: 'Scrollable list',
  ),
  'GridView': NativeWidgetMeta(
    type: BeaconType.list,
    actions: [BeaconAction.scroll, BeaconAction.assertVisible],
    description: 'Scrollable grid',
  ),
  'PageView': NativeWidgetMeta(
    type: BeaconType.pageView,
    actions: [BeaconAction.swipe, BeaconAction.scroll, BeaconAction.assertVisible],
    description: 'Paged view — swipe to change page',
  ),
  'CustomScrollView': NativeWidgetMeta(
    type: BeaconType.list,
    actions: [BeaconAction.scroll, BeaconAction.assertVisible],
    description: 'Custom scrollable view',
  ),
  'SingleChildScrollView': NativeWidgetMeta(
    type: BeaconType.scrollable,
    actions: [BeaconAction.scroll, BeaconAction.assertVisible],
    description: 'Single child scroll view',
  ),
  'ReorderableListView': NativeWidgetMeta(
    type: BeaconType.list,
    actions: [BeaconAction.scroll, BeaconAction.longPress, BeaconAction.assertVisible],
    description: 'Reorderable list — long press to drag',
  ),
  'NestedScrollView': NativeWidgetMeta(
    type: BeaconType.scrollable,
    actions: [BeaconAction.scroll, BeaconAction.assertVisible],
    description: 'Nested scroll view',
  ),

  // ── Toggles ───────────────────────────────────────────────────────────────
  'Switch': NativeWidgetMeta(
    type: BeaconType.toggle,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Toggle switch',
  ),
  'SwitchListTile': NativeWidgetMeta(
    type: BeaconType.toggle,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Switch list tile',
  ),
  'Checkbox': NativeWidgetMeta(
    type: BeaconType.toggle,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Checkbox',
  ),
  'CheckboxListTile': NativeWidgetMeta(
    type: BeaconType.toggle,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Checkbox list tile',
  ),
  'Radio': NativeWidgetMeta(
    type: BeaconType.toggle,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Radio button',
  ),
  'RadioListTile': NativeWidgetMeta(
    type: BeaconType.toggle,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Radio list tile',
  ),
  'Slider': NativeWidgetMeta(
    type: BeaconType.toggle,
    actions: [BeaconAction.swipe, BeaconAction.assertVisible],
    description: 'Slider',
  ),
  'CupertinoSwitch': NativeWidgetMeta(
    type: BeaconType.toggle,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Cupertino switch',
  ),
  'CupertinoSlider': NativeWidgetMeta(
    type: BeaconType.toggle,
    actions: [BeaconAction.swipe, BeaconAction.assertVisible],
    description: 'Cupertino slider',
  ),

  // ── Key wrappers ──────────────────────────────────────────────────────────
  // KeyedSubtree is used to attach a stable ValueKey to any widget for
  // Maestro / Flutter test targeting. Assume tappable + assertVisible.
  'KeyedSubtree': NativeWidgetMeta(
    type: BeaconType.button,
    actions: [BeaconAction.tap, BeaconAction.assertVisible],
    description: 'Keyed subtree — tappable region with stable key',
  ),
};
