import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../theme/palette.dart';
import 'layout.dart';

/// Ruled notebook paper with a margin line, painted behind the scrolling page.
class RuledPaper extends StatelessWidget {
  const RuledPaper({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _RulePainter(context.palette, Directionality.of(context)),
      child: child,
    );
  }
}

class _RulePainter extends CustomPainter {
  _RulePainter(this.palette, this.direction);

  final Palette palette;
  final TextDirection direction;

  @override
  void paint(Canvas canvas, Size size) {
    final rule = Paint()..color = palette.rule;
    for (var y = 35.0; y < size.height; y += 36) {
      canvas.drawRect(Rect.fromLTWH(0, y, size.width, 1), rule);
    }
    final start = size.width < Breakpoints.compact
        ? 16.0
        : math.max(14.0, (size.width - Breakpoints.content) / 2 - 48);
    final x = direction == TextDirection.ltr ? start : size.width - start - 2;
    canvas.drawRect(
      Rect.fromLTWH(x, 0, 2, size.height),
      Paint()..color = palette.margin,
    );
  }

  @override
  bool shouldRepaint(_RulePainter old) =>
      old.palette != palette || old.direction != direction;
}

/// The bordered card every section is built from.
class PaperCard extends StatelessWidget {
  const PaperCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(22),
    this.borderColor,
    this.radius = 12,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? borderColor;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.palette.card,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
        side: BorderSide(
          color: borderColor ?? context.palette.line,
          width: 1.5,
        ),
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}

/// A strip of tape; place it in a [Stack] with `clipBehavior: Clip.none`.
class Tape extends StatelessWidget {
  const Tape({super.key, this.width = 104, this.height = 24});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Transform.rotate(
        angle: -0.09,
        child: Container(
          width: width,
          height: height,
          color: context.palette.tape,
        ),
      ),
    );
  }
}
