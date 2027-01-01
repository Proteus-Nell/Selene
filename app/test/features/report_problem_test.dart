// Report a problem (ADR-0032).
//
// This is the one place the app helps something a user wrote reach the
// project, so what is pinned here is that they see all of it first, that the
// email holds what they saw and nothing else, and that a report cannot carry
// the log or anything recorded.

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:period_tracker/data/db/database.dart';
import 'package:period_tracker/data/transfer/export_v1.dart';
import 'package:period_tracker/features/report/problem_report.dart';
import 'package:period_tracker/features/report/report_problem_screen.dart';
import 'package:period_tracker/features/settings/settings_screen.dart';

import 'harness.dart';

void main() {
  late AppDatabase db;

  /// Every link the email app was opened with.
  late List<Uri> opened;

  setUp(() {
    db = memoryDatabase();
    opened = <Uri>[];
  });
  tearDown(() => db.close());

  /// Pump the form on a phone running Android [android], where an email app
  /// [hasEmail].
  Future<void> pumpForm(
    WidgetTester tester, {
    String? android = '15',
    bool hasEmail = true,
    TextScaler textScaler = TextScaler.noScaling,
  }) async {
    await tester.pumpWidget(
      harness(
        const ReportProblemScreen(),
        database: db,
        textScaler: textScaler,
        overrides: <Override>[
          androidVersionProvider.overrideWith((ref) async => android),
          emailLauncherProvider.overrideWithValue((link) async {
            opened.add(link);
            return hasEmail;
          }),
        ],
      ),
    );
    await tester.pumpAndSettle();
  }

  /// Fill in the form and ask for the review.
  Future<void> review(
    WidgetTester tester, {
    required String problem,
    String? doing,
  }) async {
    final fields = find.byType(TextField);
    await tester.enterText(fields.first, problem);
    if (doing != null) await tester.enterText(fields.last, doing);
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();
  }

  group('the email', () {
    test('survives its link: spaces, line breaks and signs arrive as they '
        'were typed', () {
      const report = ProblemReport(
        subject: 'Selene problem report',
        body: 'One & two + three?\nA second line = 100%',
      );
      final link = report.mailto.toString();
      // A plus sign for a space is a web form's rule. An email app shows it.
      expect(link, contains('subject=Selene%20problem%20report'));
      expect(link, contains('One%20%26%20two%20%2B%20three%3F'));
      expect(link, contains('%0D%0A'));
      expect(link, startsWith('mailto:$problemReportAddress?'));
    });

    test('goes to the address the privacy policy names', () {
      var directory = Directory.current.absolute;
      while (!File('${directory.path}/PRIVACY_POLICY.md').existsSync()) {
        directory = directory.parent;
      }
      expect(
        File('${directory.path}/PRIVACY_POLICY.md').readAsStringSync(),
        contains('<$problemReportAddress>'),
      );
    });

    test('cannot carry the log or anything recorded', () {
      // Structural, as for the prediction layer: the code that writes a report
      // has no way to name either.
      for (final file in Directory(
        'lib/features/report',
      ).listSync().whereType<File>()) {
        final code = file
            .readAsLinesSync()
            .where((line) => !line.trimLeft().startsWith('//'))
            .join('\n');
        for (final forbidden in <String>[
          'loggerProvider',
          'RingLogger',
          'appDatabaseProvider',
          'DayLog',
          'repositories/',
        ]) {
          expect(code, isNot(contains(forbidden)), reason: file.path);
        }
      }
    });
  });

  group('the form', () {
    testWidgets('asks what went wrong before it will go on, and stops asking '
        'once something is written', (tester) async {
      await pumpForm(tester);
      final l10n = l10nOf(tester);
      await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();
      expect(find.text(l10n.reportProblemMissing), findsOneWidget);
      expect(find.byType(ReviewReportScreen), findsNothing);

      await tester.enterText(find.byType(TextField).first, 'It closed');
      await tester.pumpAndSettle();
      expect(find.text(l10n.reportProblemMissing), findsNothing);
    });

    testWidgets('keeps what was written when the review is left', (
      tester,
    ) async {
      await pumpForm(tester);
      await review(tester, problem: 'It closed', doing: 'Exporting');
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('It closed'), findsOneWidget);
      expect(find.text('Exporting'), findsOneWidget);
    });
  });

  group('the review', () {
    testWidgets('shows the whole email, and hands over exactly that', (
      tester,
    ) async {
      await pumpForm(tester);
      await review(
        tester,
        problem: 'The 08:00 reminder came at 08:40.',
        doing: 'Battery saver was on. Pixel 8.',
      );
      final l10n = l10nOf(tester);
      final body =
          'What went wrong:\nThe 08:00 reminder came at 08:40.\n\n'
          'Context:\nBattery saver was on. Pixel 8.\n\n'
          'Selene $appVersionName\nAndroid 15';
      expect(find.text(problemReportAddress), findsOneWidget);
      expect(find.text(l10n.reportSubject), findsOneWidget);
      expect(find.text(body), findsOneWidget);
      expect(opened, isEmpty, reason: 'nothing opens until it is asked to');

      await tester.tap(find.text(l10n.reportOpenEmail));
      await tester.pumpAndSettle();
      final sent = opened.single;
      expect(sent.path, problemReportAddress);
      expect(sent.queryParameters['subject'], l10n.reportSubject);
      expect(
        sent.queryParameters['body']!.replaceAll('\r\n', '\n'),
        body,
      );
    });

    testWidgets('leaves out what was not written and what cannot be read', (
      tester,
    ) async {
      await pumpForm(tester, android: null);
      await review(tester, problem: 'It closed');
      expect(
        find.text('What went wrong:\nIt closed\n\nSelene $appVersionName'),
        findsOneWidget,
      );
    });

    testWidgets('says so when there is no email app', (tester) async {
      await pumpForm(tester, hasEmail: false);
      await review(tester, problem: 'It closed');
      final l10n = l10nOf(tester);
      await tester.tap(find.text(l10n.reportOpenEmail));
      await tester.pumpAndSettle();
      expect(find.text(l10n.reportEmailFailed), findsOneWidget);
    });

    testWidgets('copies the report with the address it goes to', (
      tester,
    ) async {
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied =
                (call.arguments as Map<Object?, Object?>)['text']! as String;
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      await pumpForm(tester);
      await review(tester, problem: 'It closed');
      final l10n = l10nOf(tester);
      await tester.tap(find.text(l10n.reportCopy));
      await tester.pumpAndSettle();
      expect(copied, startsWith('$problemReportAddress\n'));
      expect(copied, contains('It closed'));
      expect(find.text(l10n.reportCopied), findsOneWidget);
    });

    testWidgets('fits a narrow phone at 200%', (tester) async {
      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await pumpForm(tester, textScaler: const TextScaler.linear(2));
      expect(tester.takeException(), isNull);
      await tester.enterText(find.byType(TextField).first, 'It closed');
      await tester.scrollUntilVisible(
        find.byType(FilledButton),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();
      expect(find.byType(ReviewReportScreen), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  testWidgets('is reached from About in Settings', (tester) async {
    await tester.pumpWidget(harness(const SettingsScreen(), database: db));
    await tester.pumpAndSettle();
    final row = find.text(l10nOf(tester).reportTitle);
    await tester.scrollUntilVisible(
      row,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(row);
    await tester.pumpAndSettle();
    expect(find.byType(ReportProblemScreen), findsOneWidget);
  });
}
