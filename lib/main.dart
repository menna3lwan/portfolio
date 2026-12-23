import 'package:flutter/semantics.dart';
import 'package:material_ui/material_ui.dart';

import 'app/portfolio_app.dart';
import 'app/settings.dart';
import 'features/splash/splash_session.dart';
import 'widgets/drawing.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Flutter web paints to a canvas; the semantics tree is what screen readers
  // (and crawlers) can read.
  SemanticsBinding.instance.ensureSemantics();
  final (settings, _) = await (AppSettings.load(), Drawing.load()).wait;
  runApp(
    PortfolioApp(
      settings: settings,
      showSplash: shouldShowSplash(),
      onSplashDone: markSplashSeen,
    ),
  );
}
