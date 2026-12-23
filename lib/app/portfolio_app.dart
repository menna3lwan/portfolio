import 'package:material_ui/material_ui.dart';

import '../features/home/home_page.dart';
import '../theme/app_theme.dart';
import 'settings.dart';

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key, required this.settings});

  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) => MaterialApp(
        title: 'Menna Elwan · Software Engineer',
        debugShowCheckedModeBanner: false,
        locale: Locale(settings.language),
        supportedLocales: const [Locale('en'), Locale('ar')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        themeMode: settings.themeMode,
        theme: buildTheme(Brightness.light, settings.language),
        darkTheme: buildTheme(Brightness.dark, settings.language),
        home: HomePage(settings: settings),
      ),
    );
  }
}
