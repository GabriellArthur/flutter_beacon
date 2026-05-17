import 'package:flutter_beacon_widget_extension/src/annotations.dart';
import 'package:flutter_beacon_widget_extension/src/native_widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('nativeWidgetCatalog', () {
    test('is non-empty', () {
      expect(nativeWidgetCatalog, isNotEmpty);
    });

    group('gesture widgets', () {
      test('GestureDetector is a button with tap/longPress/swipe', () {
        final meta = nativeWidgetCatalog['GestureDetector']!;
        expect(meta.type, BeaconType.button);
        expect(meta.actions, containsAll([BeaconAction.tap, BeaconAction.longPress, BeaconAction.swipe]));
      });

      test('InkWell is a button', () {
        final meta = nativeWidgetCatalog['InkWell']!;
        expect(meta.type, BeaconType.button);
        expect(meta.actions, contains(BeaconAction.tap));
      });
    });

    group('button widgets', () {
      for (final name in [
        'ElevatedButton', 'TextButton', 'OutlinedButton', 'FilledButton',
        'IconButton', 'FloatingActionButton', 'CupertinoButton',
      ]) {
        test('$name is a button', () {
          final meta = nativeWidgetCatalog[name]!;
          expect(meta.type, BeaconType.button);
          expect(meta.actions, contains(BeaconAction.tap));
          expect(meta.actions, contains(BeaconAction.assertVisible));
        });
      }
    });

    group('text field widgets', () {
      for (final name in ['TextField', 'TextFormField', 'CupertinoTextField', 'SearchBar']) {
        test('$name is a textField with input action', () {
          final meta = nativeWidgetCatalog[name]!;
          expect(meta.type, BeaconType.textField);
          expect(meta.actions, containsAll([
            BeaconAction.tap, BeaconAction.input, BeaconAction.assertVisible,
          ]));
        });
      }
    });

    group('scrollable widgets', () {
      test('ListView is a list with scroll', () {
        final meta = nativeWidgetCatalog['ListView']!;
        expect(meta.type, BeaconType.list);
        expect(meta.actions, contains(BeaconAction.scroll));
      });

      test('GridView is a list', () {
        final meta = nativeWidgetCatalog['GridView']!;
        expect(meta.type, BeaconType.list);
      });

      test('PageView is pageView with swipe', () {
        final meta = nativeWidgetCatalog['PageView']!;
        expect(meta.type, BeaconType.pageView);
        expect(meta.actions, contains(BeaconAction.swipe));
      });

      test('SingleChildScrollView is scrollable', () {
        final meta = nativeWidgetCatalog['SingleChildScrollView']!;
        expect(meta.type, BeaconType.scrollable);
        expect(meta.actions, contains(BeaconAction.scroll));
      });
    });

    group('toggle widgets', () {
      for (final name in ['Switch', 'Checkbox', 'Radio', 'SwitchListTile', 'CheckboxListTile']) {
        test('$name is a toggle', () {
          final meta = nativeWidgetCatalog[name]!;
          expect(meta.type, BeaconType.toggle);
          expect(meta.actions, contains(BeaconAction.tap));
        });
      }

      test('Slider has swipe action', () {
        final meta = nativeWidgetCatalog['Slider']!;
        expect(meta.type, BeaconType.toggle);
        expect(meta.actions, contains(BeaconAction.swipe));
      });
    });

    group('chip widgets', () {
      test('ChoiceChip is toggle', () {
        final meta = nativeWidgetCatalog['ChoiceChip']!;
        expect(meta.type, BeaconType.toggle);
      });

      test('ActionChip is button', () {
        final meta = nativeWidgetCatalog['ActionChip']!;
        expect(meta.type, BeaconType.button);
      });

      test('FilterChip is toggle', () {
        final meta = nativeWidgetCatalog['FilterChip']!;
        expect(meta.type, BeaconType.toggle);
      });
    });

    test('every entry has a non-empty description', () {
      for (final entry in nativeWidgetCatalog.entries) {
        expect(entry.value.description, isNotEmpty,
            reason: '${entry.key} has empty description');
      }
    });

    test('every entry has at least one action', () {
      for (final entry in nativeWidgetCatalog.entries) {
        expect(entry.value.actions, isNotEmpty,
            reason: '${entry.key} has no actions');
      }
    });

    test('KeyedSubtree is a button with tap', () {
      final meta = nativeWidgetCatalog['KeyedSubtree']!;
      expect(meta.type, BeaconType.button);
      expect(meta.actions, contains(BeaconAction.tap));
      expect(meta.actions, contains(BeaconAction.assertVisible));
    });

    test('every entry with tap also has assertVisible', () {
      for (final entry in nativeWidgetCatalog.entries) {
        if (entry.value.actions.contains(BeaconAction.tap)) {
          expect(entry.value.actions, contains(BeaconAction.assertVisible),
              reason: '${entry.key} has tap but not assertVisible');
        }
      }
    });
  });
}
