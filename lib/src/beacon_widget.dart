import 'package:flutter/widgets.dart';

import 'annotations.dart';

/// Wraps any widget with a stable [ValueKey] so Maestro can find it,
/// and provides semantic metadata that [flutter_beacon_widget_extension] builder picks up.
///
/// Use this for custom widgets that don't have a native interactive counterpart
/// (e.g., custom tappable cards, animated containers, composite components).
///
/// The builder auto-detects [BeaconWidget] usage in build methods and generates
/// [BeaconInfo] entries without any extra annotation needed.
///
/// ```dart
/// BeaconWidget(
///   id: 'radar_card_123',
///   description: 'Radar alert card — tap to see details, swipe to dismiss',
///   type: BeaconType.card,
///   actions: [BeaconAction.tap, BeaconAction.swipe],
///   child: RadarCard(radar: radar),
/// )
/// ```
class BeaconWidget extends StatelessWidget {
  const BeaconWidget({
    required this.id,
    required this.description,
    required this.type,
    required this.child,
    this.actions,
    super.key,
  });

  /// Stable identifier used as `ValueKey` and as `id:` in Maestro flows.
  final String id;

  /// Human-readable description of what this widget does and when it appears.
  final String description;

  /// Semantic type of this widget.
  final BeaconType type;

  /// Valid interactions. Defaults to [[BeaconAction.tap, BeaconAction.assertVisible]]
  /// when omitted.
  final List<BeaconAction>? actions;

  /// The actual widget to render.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    // Wraps child with a ValueKey so Flutter test and Maestro can find it.
    return KeyedSubtree(
      key: ValueKey(id),
      child: child,
    );
  }
}
