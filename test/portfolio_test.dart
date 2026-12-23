import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:menna_portfolio/app/portfolio_app.dart';
import 'package:menna_portfolio/app/settings.dart';
import 'package:menna_portfolio/content/portfolio_content.dart';
import 'package:menna_portfolio/features/hero/offline_demo_controller.dart';
import 'package:menna_portfolio/features/splash/timeline.dart';
import 'package:menna_portfolio/features/work/project_search.dart';
import 'package:menna_portfolio/features/work/work_section.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The real fonts, so that overflow checks measure real text.
Future<void> _loadFonts() async {
  const families = {
    'Atkinson': ['atkinson.ttf'],
    'Plex': ['plex-400.ttf', 'plex-700.ttf'],
    'Pen': ['pen.ttf'],
    'Ruqaa': ['ruqaa.ttf'],
  };
  for (final MapEntry(key: family, value: files) in families.entries) {
    final loader = FontLoader(family);
    for (final file in files) {
      final bytes = File('assets/fonts/$file').readAsBytesSync();
      loader.addFont(Future.value(ByteData.sublistView(bytes)));
    }
    await loader.load();
  }
}

Future<AppSettings> _pump(
  WidgetTester tester, {
  Size size = const Size(1280, 900),
  String language = 'en',
  ThemeMode themeMode = ThemeMode.light,
}) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final settings = AppSettings(language: language, themeMode: themeMode);
  await tester.pumpWidget(PortfolioApp(settings: settings));
  await tester.pumpAndSettle();
  return settings;
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(_loadFonts);
  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('splash', () {
    testWidgets('covers the page, then lifts and reports once', (tester) async {
      var done = 0;
      await tester.pumpWidget(
        PortfolioApp(
          settings: AppSettings(),
          showSplash: true,
          onSplashDone: () => done++,
        ),
      );
      expect(find.text('LOADING'), findsOneWidget);
      // The five panels hide the whole page.
      final panels = find.byKey(const Key('panel'));
      expect(panels, findsNWidgets(5));
      for (var i = 0; i < 5; i++) {
        expect(tester.getSize(panels.at(i)).height, 600);
      }
      // Every phase of the animation has to paint without throwing.
      for (var frame = 0; frame < 56; frame++) {
        await tester.pump(const Duration(milliseconds: 100));
        expect(tester.takeException(), isNull);
      }
      await tester.pumpAndSettle();
      expect(find.text('LOADING'), findsNothing);
      expect(done, 1);
    });

    test('the curves start at 0 and end where they should', () {
      for (final curve in [writeCurve, ruleCurve, meetCurve]) {
        expect(step(0, 0, 1, curve), moreOrLessEquals(0, epsilon: 0.01));
        expect(step(1, 0, 1, curve), moreOrLessEquals(1, epsilon: 0.01));
      }
      expect(step(1, 0, 1, giveCurve), moreOrLessEquals(0, epsilon: 0.01));
    });
  });

  group('offline demo', () {
    testWidgets('queues while offline, then syncs one at a time', (
      tester,
    ) async {
      final demo = OfflineDemoController();
      addTearDown(demo.dispose);
      demo
        ..toggleConnection()
        ..add()
        ..add();
      await tester.pump(const Duration(seconds: 2));
      expect(demo.invoices.where((i) => !i.synced).length, 2);

      demo.toggleConnection();
      await tester.pump(OfflineDemoController.syncStep);
      expect(demo.invoices.where((i) => !i.synced).length, 1);
      await tester.pump(OfflineDemoController.syncStep);
      expect(demo.invoices.every((i) => i.synced), isTrue);
      expect(demo.invoices.map((i) => i.number), [
        20416,
        20417,
        20418,
        20419,
        20420,
      ]);
    });

    testWidgets('going offline again stops the sync', (tester) async {
      final demo = OfflineDemoController();
      addTearDown(demo.dispose);
      demo
        ..toggleConnection()
        ..add()
        ..toggleConnection()
        ..toggleConnection();
      await tester.pump(const Duration(seconds: 2));
      expect(demo.invoices.last.synced, isFalse);
    });
  });

  group('content', () {
    test('every project image exists', () {
      for (final project in projects) {
        expect(
          File('assets/images/${project.image}.webp').existsSync(),
          isTrue,
          reason: project.image,
        );
      }
    });

    test('search works in both languages and on the stack', () {
      int count(String query, String language) =>
          projects.where((p) => projectMatches(p, query, language)).length;
      expect(count('', 'en'), projects.length);
      expect(count('  STRIPE ', 'en'), 1);
      expect(count('الطبيبة', 'ar'), 1);
      expect(count('no such thing', 'en'), 0);
    });

    test('theme and language are remembered', () async {
      final settings = AppSettings()
        ..toggleLanguage()
        ..toggleTheme(Brightness.light);
      await Future<void>.delayed(Duration.zero);
      final restored = await AppSettings.load();
      expect(restored.language, settings.language);
      expect(restored.themeMode, ThemeMode.dark);
    });
  });

  group('page', () {
    // A layout overflow raises an exception, which fails the test by itself.
    for (final width in [320.0, 390.0, 520.0, 820.0, 1024.0, 1280.0, 1600.0]) {
      for (final language in ['en', 'ar']) {
        testWidgets('lays out at ${width.toInt()} in $language', (
          tester,
        ) async {
          await _pump(tester, size: Size(width, 800), language: language);
          expect(tester.takeException(), isNull);
        });
      }
    }

    testWidgets('switches language and theme', (tester) async {
      await _pump(tester);
      await _tap(tester, find.byKey(const Key('language')));
      expect(find.text(Ui.workTitle.ar), findsOneWidget);
      expect(
        Directionality.of(tester.element(find.text(Ui.workTitle.ar))),
        TextDirection.rtl,
      );
      await _tap(tester, find.byKey(const Key('theme')));
      expect(
        Theme.of(tester.element(find.text(Ui.workTitle.ar))).brightness,
        Brightness.dark,
      );
    });

    testWidgets('filters projects and searches', (tester) async {
      await _pump(tester);
      expect(find.byType(ProjectCard), findsNWidgets(6));
      await _tap(tester, find.byKey(const Key('filter-freelance')));
      expect(find.byType(ProjectCard), findsOneWidget);
      await _tap(tester, find.byKey(const Key('filter-all')));
      await tester.enterText(find.byKey(const Key('search')), 'stripe');
      await tester.pumpAndSettle();
      expect(find.byType(ProjectCard), findsOneWidget);
    });

    testWidgets('"/" focuses the search field', (tester) async {
      await _pump(tester);
      await tester.sendKeyEvent(LogicalKeyboardKey.slash, character: '/');
      await tester.pumpAndSettle();
      final field = tester.widget<TextField>(find.byKey(const Key('search')));
      expect(field.focusNode!.hasFocus, isTrue);
    });

    testWidgets('experience rows start closed and open on tap', (tester) async {
      await _pump(tester);
      final point = find.text(journey[2].points.first.en);
      expect(point, findsNothing);
      await _tap(tester, find.text(journey[2].organisation.en));
      expect(point, findsOneWidget);
    });

    testWidgets('a sticky note flips, drags with a mouse and tidies', (
      tester,
    ) async {
      await _pump(tester);
      final front = find.text(stickyNotes.first.front.en);
      await tester.ensureVisible(front);
      await tester.pumpAndSettle();
      final home = tester.getCenter(front);

      await tester.drag(
        front,
        const Offset(120, 40),
        kind: PointerDeviceKind.mouse,
      );
      await tester.pumpAndSettle();
      expect(tester.getCenter(front).dx, greaterThan(home.dx + 60));

      await _tap(tester, front);
      expect(find.text(stickyNotes.first.back.en), findsOneWidget);
      await _tap(tester, find.byKey(const Key('tidy')));
      expect(tester.getCenter(front).dx, moreOrLessEquals(home.dx, epsilon: 1));
    });

    testWidgets('the CV opens and closes', (tester) async {
      await _pump(tester, size: const Size(390, 800));
      await _tap(tester, find.byKey(const Key('readCv')));
      expect(find.text(Ui.downloadPdf.en), findsOneWidget);
      await _tap(tester, find.byKey(const Key('closeCv')));
      expect(find.text(Ui.downloadPdf.en), findsNothing);
    });

    testWidgets('the menu reaches a section on a phone', (tester) async {
      await _pump(tester, size: const Size(390, 800));
      await _tap(tester, find.byKey(const Key('menu')));
      await tester.tap(find.widgetWithText(TextButton, Ui.about.en));
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(find.text(aboutTitle.en)).dy, lessThan(800));
    });

    testWidgets('copies the email address', (tester) async {
      final calls = <MethodCall>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          calls.add(call);
          return null;
        },
      );
      await _pump(tester);
      await _tap(tester, find.byKey(const Key('copyEmail')));
      final copy = calls.singleWhere((c) => c.method == 'Clipboard.setData');
      expect((copy.arguments as Map)['text'], Links.email);
      expect(find.text(Ui.copied.en), findsOneWidget);
    });
  });
}
