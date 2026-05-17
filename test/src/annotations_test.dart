import 'package:flutter_beacon_widget_extension/flutter_beacon_widget_extension.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('BeaconType', () {
    test('all values present', () {
      expect(BeaconType.values, containsAll([
        BeaconType.button,
        BeaconType.list,
        BeaconType.pageView,
        BeaconType.textField,
        BeaconType.card,
        BeaconType.screen,
        BeaconType.modal,
        BeaconType.badge,
        BeaconType.tab,
        BeaconType.toggle,
        BeaconType.scrollable,
        BeaconType.other,
      ]));
    });

    test('index order is stable', () {
      expect(BeaconType.button.index, 0);
      expect(BeaconType.list.index, 1);
      expect(BeaconType.screen.index, 5);
    });
  });

  group('BeaconAction', () {
    test('all values present', () {
      expect(BeaconAction.values, containsAll([
        BeaconAction.tap,
        BeaconAction.input,
        BeaconAction.scroll,
        BeaconAction.longPress,
        BeaconAction.swipe,
        BeaconAction.assertVisible,
      ]));
    });
  });

  group('Beacon annotation', () {
    test('can be instantiated', () {
      const beacon = Beacon(
        description: 'Test screen',
        type: BeaconType.screen,
        actions: [BeaconAction.assertVisible],
        id: 'test_screen',
      );
      expect(beacon.description, 'Test screen');
      expect(beacon.type, BeaconType.screen);
      expect(beacon.actions, [BeaconAction.assertVisible]);
      expect(beacon.id, 'test_screen');
    });

    test('id and actions are optional', () {
      const beacon = Beacon(
        description: 'Minimal',
        type: BeaconType.other,
      );
      expect(beacon.id, isNull);
      expect(beacon.actions, isNull);
    });
  });
}
