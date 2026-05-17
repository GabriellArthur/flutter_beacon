import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:flutter_beacon_widget_extension/builder.dart';
import 'package:test/test.dart';

void main() {
  group('BeaconBuilder', () {
    Future<String?> runBuilder(String sourceCode) async {
      final writer = InMemoryAssetWriter();
      await testBuilder(
        beaconBuilder(BuilderOptions.empty),
        {
          'pkg|lib/test_widget.dart': sourceCode,
        },
        writer: writer,
      );
      final outputId = makeAssetId('pkg|lib/test_widget.beacon.dart');
      final bytes = writer.assets[outputId];
      return bytes != null ? String.fromCharCodes(bytes) : null;
    }

    test('generates no file when no beacons found', () async {
      final out = await runBuilder('''
import 'package:flutter/material.dart';
class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) => const Text('hello');
}
''');
      expect(out, isNull);
    });

    test('detects ElevatedButton with ValueKey (MethodInvocation form)', () async {
      final out = await runBuilder('''
import 'package:flutter/material.dart';
Widget build(context) => ElevatedButton(
  key: ValueKey('my_button'),
  onPressed: () {},
  child: const Text('Go'),
);
''');
      expect(out, isNotNull);
      expect(out, contains("key: 'my_button'"));
      expect(out, contains('BeaconType.button'));
      expect(out, contains('BeaconAction.tap'));
      expect(out, contains('BeaconAction.assertVisible'));
    });

    test('detects TextField with ValueKey', () async {
      final out = await runBuilder('''
import 'package:flutter/material.dart';
Widget build(context) => TextField(
  key: ValueKey('email_input'),
);
''');
      expect(out, isNotNull);
      expect(out, contains("key: 'email_input'"));
      expect(out, contains('BeaconType.textField'));
      expect(out, contains('BeaconAction.input'));
    });

    test('detects ListView with ValueKey', () async {
      final out = await runBuilder('''
import 'package:flutter/material.dart';
Widget build(context) => ListView(
  key: ValueKey('results_list'),
  children: [],
);
''');
      expect(out, isNotNull);
      expect(out, contains("key: 'results_list'"));
      expect(out, contains('BeaconType.list'));
      expect(out, contains('BeaconAction.scroll'));
    });

    test('detects GestureDetector with ValueKey', () async {
      final out = await runBuilder('''
import 'package:flutter/material.dart';
Widget build(context) => GestureDetector(
  key: ValueKey('profile_avatar'),
  onTap: () {},
  child: const Text('x'),
);
''');
      expect(out, isNotNull);
      expect(out, contains("key: 'profile_avatar'"));
      expect(out, contains('BeaconType.button'));
      expect(out, contains('BeaconAction.longPress'));
      expect(out, contains('BeaconAction.swipe'));
    });

    test('detects BeaconWidget by id', () async {
      final out = await runBuilder('''
import 'package:flutter_beacon_widget_extension/flutter_beacon_widget_extension.dart';
Widget build(context) => BeaconWidget(
  id: 'radar_card',
  description: 'Radar alert card',
  type: BeaconType.card,
  actions: [BeaconAction.tap, BeaconAction.swipe],
  child: const Text('card'),
);
''');
      expect(out, isNotNull);
      expect(out, contains("key: 'radar_card'"));
      expect(out, contains('BeaconType.card'));
      expect(out, contains('BeaconAction.swipe'));
    });

    test('detects custom widget with ValueKey using heuristic (button)', () async {
      final out = await runBuilder('''
import 'package:flutter/material.dart';
Widget build(context) => AuthPrimaryButton(
  key: ValueKey('submit_btn'),
  onPressed: () {},
);
''');
      expect(out, isNotNull);
      expect(out, contains("key: 'submit_btn'"));
      expect(out, contains('BeaconType.button'));
    });

    test('detects custom widget with ValueKey using heuristic (textField)', () async {
      final out = await runBuilder('''
import 'package:flutter/material.dart';
Widget build(context) => AuthInputField(
  key: ValueKey('password_field'),
);
''');
      expect(out, isNotNull);
      expect(out, contains("key: 'password_field'"));
      expect(out, contains('BeaconType.textField'));
    });

    test('detects const ValueKey form', () async {
      final out = await runBuilder('''
import 'package:flutter/material.dart';
Widget build(context) => InkWell(
  key: const ValueKey('inkwell_tap'),
  onTap: () {},
  child: const Text('x'),
);
''');
      expect(out, isNotNull);
      expect(out, contains("key: 'inkwell_tap'"));
    });

    test('ignores native widget without key', () async {
      final out = await runBuilder('''
import 'package:flutter/material.dart';
Widget build(context) => ElevatedButton(
  onPressed: () {},
  child: const Text('Go'),
);
''');
      // No key — should produce no output (or output without the widget entry)
      if (out != null) {
        expect(out, isNot(contains('BeaconType.button')));
      }
    });

    test('deduplicates entries with same key', () async {
      final out = await runBuilder('''
import 'package:flutter/material.dart';
Widget build1(context) => ElevatedButton(
  key: ValueKey('same_key'),
  onPressed: () {},
  child: const Text('A'),
);
Widget build2(context) => TextButton(
  key: ValueKey('same_key'),
  onPressed: () {},
  child: const Text('B'),
);
''');
      if (out != null) {
        // Count occurrences of same_key
        final count = RegExp("key: 'same_key'").allMatches(out).length;
        expect(count, 1);
      }
    });

    test('generated file has correct header', () async {
      final out = await runBuilder('''
import 'package:flutter/material.dart';
Widget build(context) => Switch(
  key: ValueKey('my_switch'),
  value: true,
  onChanged: (_) {},
);
''');
      expect(out, isNotNull);
      expect(out, contains('// GENERATED BY flutter_beacon_widget_extension'));
      expect(out, contains('DO NOT EDIT'));
      expect(out, contains("import 'package:flutter_beacon_widget_extension/flutter_beacon_widget_extension.dart'"));
      expect(out, contains('const List<BeaconInfo> testWidgetBeacons = ['));
    });
  });
}
