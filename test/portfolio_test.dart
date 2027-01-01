import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:menna_portfolio/app/portfolio_app.dart';
import 'package:menna_portfolio/app/settings.dart';
import 'package:menna_portfolio/content/cases.dart';
import 'package:menna_portfolio/content/drawing_words.dart';
import 'package:menna_portfolio/content/models.dart';
import 'package:menna_portfolio/content/portfolio_content.dart';
import 'package:menna_portfolio/features/cases/case_answer.dart';
import 'package:menna_portfolio/features/cases/case_note.dart';
import 'package:menna_portfolio/features/collab/review_controller.dart';
import 'package:menna_portfolio/features/collab/review_desk.dart';
import 'package:menna_portfolio/features/hero/offline_demo_controller.dart';
import 'package:menna_portfolio/features/splash/timeline.dart';
import 'package:menna_portfolio/features/work/project_search.dart';
import 'package:menna_portfolio/features/work/work_section.dart';
import 'package:menna_portfolio/theme/app_theme.dart';
import 'package:menna_portfolio/widgets/buttons.dart';
import 'package:menna_portfolio/widgets/drawing.dart';
import 'package:menna_portfolio/widgets/sketch.dart';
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

/// Shows the page to a visitor who asks for less motion, unless it is [moving]:
/// a drawing on the screen repeats forever, so the page would never settle.
Future<AppSettings> _pump(
  WidgetTester tester, {
  Size size = const Size(1280, 900),
  String language = 'en',
  ThemeMode themeMode = ThemeMode.light,
  bool moving = false,
}) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  if (!moving) {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
  }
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

/// The note of the question that engineers know as [name].
Finder _note(String name) => find.byWidgetPredicate(
  (widget) => widget is CaseNote && cases[widget.index].name.en == name,
);

/// Opens every question, project and job.
Future<void> _openEverything(WidgetTester tester, String language) async {
  for (final note in tester.widgetList<CaseNote>(find.byType(CaseNote))) {
    note.onTap();
    await tester.pump();
  }
  final readIt = find.widgetWithText(LinkText, Ui.readIt.of(language));
  for (final link in tester.widgetList<LinkText>(readIt).toList()) {
    link.onPressed();
  }
  final rows = find.ancestor(
    of: find.text('+'),
    matching: find.byType(InkWell),
  );
  for (final row in tester.widgetList<InkWell>(rows).toList()) {
    row.onTap!();
  }
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadFonts();
    await Drawing.load();
  });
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
      final names = [
        for (final project in projects) ...[
          'work-${project.image}',
          'work-${project.image}-moving',
        ],
        for (final language in ['en', 'ar']) ...[
          'joby-web-$language',
          'joby-phone-$language',
        ],
        'joby-logo',
      ];
      for (final name in names) {
        expect(
          File('assets/images/$name.webp').existsSync(),
          isTrue,
          reason: name,
        );
      }
    });

    test('every drawing exists', () {
      expect(
        Drawing.names,
        containsAll({
          for (final item in cases) ...[
            'doodle-${item.doodle}',
            for (final answer in item.answers)
              for (final scene in answer.scenes) scene.drawing,
          ],
          for (final project in projects) ?project.scene?.drawing,
          for (final fix in pullRequests) fix.scene.drawing,
          for (final part in jobyParts) 'doodle-${part.doodle}',
          'doodle-bin',
          'doodle-cup',
          'letter',
        }),
      );
    });

    test('the words in the drawings have Arabic', () {
      // Code, and what tools show, is the same in both languages.
      final same = RegExp(
        r'^([\d,.]+( ms)?|v\d|7f3a|API|Item|Unit|build|commit|full_name|layout|'
        r'name|paint|pin|theme|token|user id)$',
      );
      final untranslated = {
        for (final name in Drawing.names)
          for (final words in Drawing.named(name)!.words)
            if (!hasArabic(inArabic(words)) && !same.hasMatch(words)) words,
      };
      expect(untranslated, isEmpty);
    });

    test('both languages link to the same places', () {
      final copy = [
        summary,
        for (final project in projects) project.challenge,
        for (final item in cases)
          for (final answer in item.answers)
            for (final (_, line) in answer.lines) line,
      ];
      List<String> links(String text) => [
        for (final link in RegExp(r'\]\(([^)]+)\)').allMatches(text)) link[1]!,
      ];
      expect(copy.expand((text) => links(text.en)), isNotEmpty);
      for (final text in copy) {
        expect(links(text.ar), unorderedEquals(links(text.en)));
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

    test('search finds questions, but not the addresses of their links', () {
      int count(String query, String language) =>
          cases.where((item) => caseMatches(item, query, language)).length;
      expect(count('', 'en'), cases.length);
      expect(count('network drops', 'en'), 1);
      expect(count('idempotency', 'ar'), 1);
      expect(count('الأزرار', 'ar'), 0);
      expect(count('github.com', 'en'), 0);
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
    for (final width in <double>[
      320,
      390,
      520,
      820,
      1024,
      1160,
      1260,
      1280,
      1440,
      1700,
      1920,
    ]) {
      for (final language in ['en', 'ar']) {
        testWidgets('fits ${width.toInt()} in $language, open and closed', (
          tester,
        ) async {
          await _pump(tester, size: Size(width, 800), language: language);
          expect(tester.takeException(), isNull);
          await _openEverything(tester, language);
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

  group('the collab', () {
    final publish = find.byKey(const Key('publish'));
    final throwAway = find.byKey(const Key('throwAway'));

    test('puts only real jobs online, whatever the visitor decides', () {
      final review = ReviewController();
      addTearDown(review.dispose);
      for (final note in jobNotes) {
        final wrong = review.decide(publish: !note.real);
        expect(wrong, note.real ? Outcome.rescued : Outcome.binned);
        expect(review.reply, (
          note.real ? note.onThrow : note.onPublish,
          good: false,
        ));
        review.settle(wrong);
        if (!note.real) continue;
        expect(review.job, note);
        review.settle(review.decide(publish: true));
      }
      expect(review.job, isNull);
      expect(review.online, [
        firstOnline,
        for (final note in jobNotes)
          if (note.real) note.title,
      ]);

      review.restart();
      expect(review.job, jobNotes.first);
      expect(review.online, [firstOnline]);
    });

    Finder onDesk(Tx words) => find.descendant(
      of: find.byType(ReviewDesk),
      matching: find.text(words.en),
    );

    for (final moving in [false, true]) {
      testWidgets('goes through the jobs and starts again, '
          '${moving ? 'moving' : 'still'}', (tester) async {
        // Low, so that no drawing further down is on the screen and repeats.
        await _pump(tester, size: const Size(1280, 500), moving: moving);
        for (final note in jobNotes) {
          expect(onDesk(note.title), findsOneWidget);
          await _tap(tester, note.real ? throwAway : publish);
          if (!note.real) continue;
          // It came back.
          expect(onDesk(note.onThrow), findsOneWidget);
          await _tap(tester, publish);
          // Now it is on the website.
          expect(onDesk(note.title), findsOneWidget);
        }
        expect(onDesk(Ui.allReal), findsOneWidget);
        expect(throwAway, findsNothing);

        await _tap(tester, find.widgetWithText(AppButton, Ui.startAgain.en));
        expect(onDesk(jobNotes.first.title), findsOneWidget);
        expect(onDesk(jobNotes.last.title), findsNothing);
      });
    }

    testWidgets('takes one decision at a time', (tester) async {
      await _pump(tester, size: const Size(1280, 500), moving: true);
      await _tap(tester, publish);
      expect(onDesk(jobNotes[1].title), findsOneWidget);
      await tester.tap(throwAway);
      await tester.pump();
      // Long before it is in the bin.
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(throwAway);
      await tester.tap(publish);
      await tester.pumpAndSettle();
      expect(onDesk(jobNotes[2].title), findsOneWidget);
    });

    testWidgets('is reached from the header and from the search', (
      tester,
    ) async {
      await _pump(tester);
      final title = find.text(Ui.jobyTitle.en);
      await tester.tap(find.widgetWithText(TextButton, Ui.collab.en));
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(title).dy, inInclusiveRange(0, 900));

      for (final (query, found) in [
        // Projects come first.
        ('flutter', Ui.workTitle),
        ('next.js', Ui.jobyTitle),
      ]) {
        await tester.enterText(find.byKey(const Key('search')), query);
        await tester.pumpAndSettle();
        await tester.testTextInput.receiveAction(TextInputAction.done);
        await tester.pumpAndSettle();
        expect(
          tester.getTopLeft(find.text(found.en)).dy,
          inInclusiveRange(0, 900),
          reason: query,
        );
      }
    });
  });

  group('the question wall', () {
    testWidgets('shows one answer beside it', (tester) async {
      await _pump(tester);
      expect(find.byType(CaseAnswer), findsOneWidget);
      expect(find.text('Offline first'), findsWidgets);
      await _tap(tester, _note('Key rotation'));
      final answer = tester.widget<CaseAnswer>(find.byType(CaseAnswer));
      expect(answer.item.name.en, 'Key rotation');
    });

    testWidgets('has notes that a mouse drags, and tidies up', (tester) async {
      await _pump(tester);
      final note = _note('Idempotency');
      await tester.ensureVisible(note);
      await tester.pumpAndSettle();
      final home = tester.getCenter(note);

      await tester.drag(
        note,
        const Offset(80, 60),
        kind: PointerDeviceKind.mouse,
      );
      await tester.pumpAndSettle();
      expect(tester.getCenter(note), isNot(home));
      // It was dragged, not opened.
      final answer = tester.widget<CaseAnswer>(find.byType(CaseAnswer));
      expect(answer.item.name.en, 'Offline first');

      await _tap(tester, find.byKey(const Key('tidy')));
      final tidied = tester.getCenter(note);
      expect(tidied.dx, moreOrLessEquals(home.dx, epsilon: 1));
    });

    testWidgets('lets a finger scroll the page', (tester) async {
      await _pump(tester);
      final note = _note('Idempotency');
      await tester.ensureVisible(note);
      await tester.pumpAndSettle();
      final before = tester.getCenter(note).dy;
      final other = tester.getCenter(_note('Profiling')).dy;
      await tester.drag(note, const Offset(0, -150));
      await tester.pumpAndSettle();
      final moved = tester.getCenter(note).dy - before;
      expect(moved, lessThan(-50));
      expect(tester.getCenter(_note('Profiling')).dy - other, moved);
    });

    testWidgets('opens an answer under its row on a phone', (tester) async {
      await _pump(tester, size: const Size(390, 800));
      expect(find.byType(CaseAnswer), findsNothing);
      final note = _note('Race conditions');
      await _tap(tester, note);
      final answer = find.byType(CaseAnswer);
      expect(answer, findsOneWidget);
      expect(
        tester.getTopLeft(answer).dy,
        inExclusiveRange(
          tester.getCenter(note).dy,
          tester.getCenter(_note('Graceful degradation')).dy,
        ),
      );
      await _tap(tester, note);
      expect(answer, findsNothing);
    });

    testWidgets('goes through the steps of a drawing and starts over', (
      tester,
    ) async {
      await _pump(tester);
      final scenes = cases.first.answers.single.scenes;
      expect(scenes.length, 4);
      for (final scene in scenes) {
        await _tap(tester, find.widgetWithText(PaperButton, scene.next!.en));
      }
      expect(find.text(scenes.first.next!.en), findsOneWidget);
    });

    testWidgets('waits for a choice where there is one', (tester) async {
      await _pump(tester);
      await _tap(tester, _note('Incident response'));
      final sketch = find.descendant(
        of: find.byType(CaseAnswer),
        matching: find.byType(Sketch),
      );
      expect(sketch, findsNothing);
      final item = tester.widget<CaseAnswer>(find.byType(CaseAnswer)).item;
      expect(item.answers.length, 2);
      for (final answer in item.answers) {
        await _tap(tester, find.widgetWithText(PaperButton, answer.button!.en));
        expect(tester.widget<Sketch>(sketch).scene, answer.scenes.single);
      }
    });

    testWidgets('moves only on the screen, and a tap pauses a drawing', (
      tester,
    ) async {
      await _pump(tester, moving: true);
      // The page settled, so nothing repeats out of sight.
      expect(tester.hasRunningAnimations, isFalse);

      final sketch = find.byType(Sketch).first;
      await tester.ensureVisible(find.byKey(const Key('tidy')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(tester.hasRunningAnimations, isTrue);
      expect(find.byIcon(Icons.play_circle_fill), findsNothing);
      await tester.tap(sketch);
      await tester.pump();
      expect(find.byIcon(Icons.play_circle_fill), findsOneWidget);
    });
  });
}
