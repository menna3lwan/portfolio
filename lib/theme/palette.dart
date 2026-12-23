import 'package:material_ui/material_ui.dart';

/// Design tokens. The accent comes from the logo (red-orange and near black).
@immutable
class Palette extends ThemeExtension<Palette> {
  const Palette({
    required this.ink,
    required this.body,
    required this.muted,
    required this.accent,
    required this.accentSoft,
    required this.onAccent,
    required this.line,
    required this.border,
    required this.rule,
    required this.margin,
    required this.page,
    required this.frame,
    required this.card,
    required this.well,
    required this.ok,
    required this.okSoft,
    required this.warn,
    required this.warnSoft,
    required this.tape,
    required this.mark,
    required this.shotStart,
    required this.shotEnd,
    required this.tabs,
  });

  final Color ink, body, muted, accent, accentSoft, onAccent;
  final Color line, border, rule, margin, page, frame, card, well;
  final Color ok, okSoft, warn, warnSoft, tape, mark, shotStart, shotEnd;

  /// Background and foreground of the three side tabs.
  final List<(Color, Color)> tabs;

  static const light = Palette(
    ink: Color(0xFF101010),
    body: Color(0xFF38322F),
    muted: Color(0xFF655C57),
    accent: Color(0xFFC4360B),
    accentSoft: Color(0xFFFDECE5),
    onAccent: Color(0xFFFFFFFF),
    line: Color(0xFFD8CCC5),
    border: Color(0xFFE9E0DA),
    rule: Color(0xFFF0E8E2),
    margin: Color(0xFFF4B9A4),
    page: Color(0xFFFFFDFB),
    frame: Color(0xFFF8F4F1),
    card: Color(0xFFFFFFFF),
    well: Color(0xFFF3EDE9),
    ok: Color(0xFF0A6640),
    okSoft: Color(0xFFE6F5EC),
    warn: Color(0xFF7A5300),
    warnSoft: Color(0xFFFFF4D6),
    tape: Color(0x4DE04010),
    mark: Color(0x38E04010),
    shotStart: Color(0xFFFDEEE7),
    shotEnd: Color(0xFFF6C4B1),
    tabs: [
      (Color(0xFFE04010), Color(0xFFFFFFFF)),
      (Color(0xFF101010), Color(0xFFFFFFFF)),
      (Color(0xFFF9D8CC), Color(0xFF7C2204)),
    ],
  );

  static const dark = Palette(
    ink: Color(0xFFF6F2EF),
    body: Color(0xFFD5CCC6),
    muted: Color(0xFFA99F99),
    accent: Color(0xFFFF7048),
    accentSoft: Color(0xFF2E1A13),
    onAccent: Color(0xFF140A06),
    line: Color(0xFF3D3532),
    border: Color(0xFF2E2826),
    rule: Color(0xFF1C1918),
    margin: Color(0xFF6B2A15),
    page: Color(0xFF101010),
    frame: Color(0xFF171514),
    card: Color(0xFF1A1817),
    well: Color(0xFF282321),
    ok: Color(0xFF6FD3A2),
    okSoft: Color(0xFF11301F),
    warn: Color(0xFFF3C35B),
    warnSoft: Color(0xFF33270D),
    tape: Color(0x59FF7048),
    mark: Color(0x48FF7048),
    shotStart: Color(0xFF3A2017),
    shotEnd: Color(0xFF1F1512),
    tabs: [
      (Color(0xFFE04010), Color(0xFFFFFFFF)),
      (Color(0xFFF6F2EF), Color(0xFF101010)),
      (Color(0xFF3A2017), Color(0xFFFFB8A3)),
    ],
  );

  @override
  Palette copyWith() => this;

  // The theme switch is instant enough that interpolating 22 colours is not
  // worth the code: snap halfway.
  @override
  Palette lerp(Palette? other, double t) =>
      other == null || t < 0.5 ? this : other;
}

/// Colored paper, which looks the same in both themes.
abstract final class Sticky {
  static const orange = Color(0xFFE04010);
  static const yellow = Color(0xFFFFF1B8);
  static const peach = Color(0xFFFFD9CC);
  static const ink = Color(0xFF101010);
}
