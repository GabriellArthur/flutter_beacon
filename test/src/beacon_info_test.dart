import 'package:flutter_beacon_widget_extension/flutter_beacon_widget_extension.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('BeaconInfo', () {
    const info = BeaconInfo(
      key: 'login_submit_button',
      description: 'Login submit button',
      type: BeaconType.button,
      actions: [BeaconAction.tap, BeaconAction.assertVisible],
      widgetClass: 'AuthPrimaryButton',
      sourcePath: 'lib/features/auth/presentation/pages/login_page.dart',
      sourceLine: 100,
    );

    test('stores all fields', () {
      expect(info.key, 'login_submit_button');
      expect(info.description, 'Login submit button');
      expect(info.type, BeaconType.button);
      expect(info.actions, [BeaconAction.tap, BeaconAction.assertVisible]);
      expect(info.widgetClass, 'AuthPrimaryButton');
      expect(info.sourceLine, 100);
    });

    test('toString includes key, type, class, path', () {
      final s = info.toString();
      expect(s, contains('login_submit_button'));
      expect(s, contains('button'));
      expect(s, contains('AuthPrimaryButton'));
    });
  });

  group('BeaconInfo.maestroHint', () {
    test('tap action', () {
      const info = BeaconInfo(
        key: 'my_button',
        description: 'd',
        type: BeaconType.button,
        actions: [BeaconAction.tap],
        widgetClass: 'W',
        sourcePath: 'p',
        sourceLine: 0,
      );
      expect(info.maestroHint, contains('tapOn:'));
      expect(info.maestroHint, contains('id: "my_button"'));
    });

    test('input action', () {
      const info = BeaconInfo(
        key: 'email_field',
        description: 'd',
        type: BeaconType.textField,
        actions: [BeaconAction.input],
        widgetClass: 'W',
        sourcePath: 'p',
        sourceLine: 0,
      );
      expect(info.maestroHint, contains('inputText:'));
      expect(info.maestroHint, contains('text: "<value>"'));
    });

    test('scroll action', () {
      const info = BeaconInfo(
        key: 'history_list',
        description: 'd',
        type: BeaconType.list,
        actions: [BeaconAction.scroll],
        widgetClass: 'W',
        sourcePath: 'p',
        sourceLine: 0,
      );
      expect(info.maestroHint, contains('scrollUntilVisible:'));
      expect(info.maestroHint, contains('direction: DOWN'));
    });

    test('swipe action', () {
      const info = BeaconInfo(
        key: 'radar_card',
        description: 'd',
        type: BeaconType.card,
        actions: [BeaconAction.swipe],
        widgetClass: 'W',
        sourcePath: 'p',
        sourceLine: 0,
      );
      expect(info.maestroHint, contains('swipe:'));
      expect(info.maestroHint, contains('from:\n      id: "radar_card"'));
    });

    test('longPress action', () {
      const info = BeaconInfo(
        key: 'item',
        description: 'd',
        type: BeaconType.card,
        actions: [BeaconAction.longPress],
        widgetClass: 'W',
        sourcePath: 'p',
        sourceLine: 0,
      );
      expect(info.maestroHint, contains('longPressOn:'));
    });

    test('assertVisible action', () {
      const info = BeaconInfo(
        key: 'screen_root',
        description: 'd',
        type: BeaconType.screen,
        actions: [BeaconAction.assertVisible],
        widgetClass: 'W',
        sourcePath: 'p',
        sourceLine: 0,
      );
      expect(info.maestroHint, contains('assertVisible:'));
    });

    test('multiple actions produce all snippets joined by newline', () {
      const info = BeaconInfo(
        key: 'email_field',
        description: 'd',
        type: BeaconType.textField,
        actions: [BeaconAction.tap, BeaconAction.input, BeaconAction.assertVisible],
        widgetClass: 'W',
        sourcePath: 'p',
        sourceLine: 0,
      );
      final hint = info.maestroHint;
      expect(hint, contains('tapOn:'));
      expect(hint, contains('inputText:'));
      expect(hint, contains('assertVisible:'));
    });

    test('empty actions returns empty string', () {
      const info = BeaconInfo(
        key: 'k',
        description: 'd',
        type: BeaconType.other,
        actions: [],
        widgetClass: 'W',
        sourcePath: 'p',
        sourceLine: 0,
      );
      expect(info.maestroHint, isEmpty);
    });
  });
}
