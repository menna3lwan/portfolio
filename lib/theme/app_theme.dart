import 'package:material_ui/material_ui.dart';

import '../content/models.dart';
import 'palette.dart';

ThemeData buildTheme(Brightness brightness, String language) {
  final palette = brightness == Brightness.dark ? Palette.dark : Palette.light;
  final arabic = language == 'ar';
  final family = arabic ? 'Plex' : 'Atkinson';
  final base = ThemeData(
    brightness: brightness,
    fontFamily: family,
    fontFamilyFallback: [arabic ? 'Atkinson' : 'Plex'],
    scaffoldBackgroundColor: palette.page,
    // Desktop browsers would get lower buttons than the design asks for.
    visualDensity: VisualDensity.standard,
    colorScheme: ColorScheme.fromSeed(
      seedColor: palette.accent,
      brightness: brightness,
    ).copyWith(primary: palette.accent, surface: palette.card),
    extensions: [palette],
  );
  return base.copyWith(
    textTheme: base.textTheme.apply(
      bodyColor: palette.ink,
      displayColor: palette.ink,
    ),
  );
}

final _arabicLetter = RegExp('[\u0600-\u06ff]');

bool hasArabic(String text) => text.contains(_arabicLetter);

extension ThemeContext on BuildContext {
  Palette get palette => Theme.of(this).extension<Palette>()!;

  String get language => Localizations.localeOf(this).languageCode;

  bool get isArabic => language == 'ar';

  String tr(Tx text) => text.of(language);

  /// Body and heading text. The Latin face is a variable font, so the weight is
  /// set on its axis as well.
  TextStyle text(
    double size, {
    FontWeight weight = FontWeight.w400,
    Color? color,
    double height = 1.55,
    double spacing = 0,
  }) {
    return TextStyle(
      fontFamily: isArabic ? 'Plex' : 'Atkinson',
      fontFamilyFallback: [isArabic ? 'Atkinson' : 'Plex'],
      fontSize: size,
      fontWeight: weight,
      fontVariations: [FontVariation('wght', weight.value.toDouble())],
      color: color ?? palette.ink,
      height: height,
      letterSpacing: isArabic ? 0 : spacing,
    );
  }

  /// Handwriting. Words that are [latin] in both languages keep the Latin hand.
  TextStyle hand(
    double size, {
    Color? color,
    double height = 1.15,
    bool latin = false,
  }) {
    final arabic = isArabic && !latin;
    return TextStyle(
      fontFamily: arabic ? 'Ruqaa' : 'Pen',
      fontFamilyFallback: const ['Pen', 'Ruqaa', 'Atkinson'],
      fontSize: arabic ? size * 0.82 : size,
      color: color ?? palette.accent,
      height: arabic ? height + 0.25 : height,
    );
  }
}
