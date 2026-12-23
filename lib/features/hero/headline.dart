import 'package:material_ui/material_ui.dart';

import '../../content/portfolio_content.dart';
import '../../theme/app_theme.dart';
import '../../widgets/entrance.dart';

/// The headline, as large as its longest line allows, with a marker drawn over
/// the words in brackets.
class Headline extends StatelessWidget {
  const Headline({super.key});

  static const _largest = 116.0;

  @override
  Widget build(BuildContext context) {
    final lines = [for (final line in Ui.headline) context.tr(line)];
    final style = context.text(
      _largest,
      weight: FontWeight.w700,
      height: context.isArabic ? 1.45 : 1.12,
      spacing: -2.4,
    );
    return Semantics(
      header: true,
      label: lines.join(' ').replaceAll(RegExp(r'[\[\]]'), ''),
      excludeSemantics: true,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.centerStart,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final (index, line) in lines.indexed)
              _Line(line, style: style, delay: 250 * (index + 1)),
          ],
        ),
      ),
    );
  }
}

/// A line such as `before [marked] after`.
class _Line extends StatelessWidget {
  const _Line(this.line, {required this.style, required this.delay});

  final String line;
  final TextStyle style;

  /// Milliseconds before the marker starts.
  final int delay;

  @override
  Widget build(BuildContext context) {
    final [before, marked, after] = line.split(RegExp(r'[\[\]]'));
    final color = context.palette.mark;
    final direction = Directionality.of(context);
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: before),
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: Entrance(
              delay: Duration(milliseconds: delay),
              builder: (context, progress) => CustomPaint(
                painter: _Marker(color, progress, direction),
                child: Text(marked, softWrap: false, style: style),
              ),
            ),
          ),
          TextSpan(text: after),
        ],
      ),
      softWrap: false,
      style: style,
    );
  }
}

/// One stroke of a highlighter, from the side the line starts on.
class _Marker extends CustomPainter {
  _Marker(this.color, this.progress, this.direction);

  final Color color;
  final double progress;
  final TextDirection direction;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress == 0) return;
    if (direction == TextDirection.rtl) {
      canvas
        ..translate(size.width, 0)
        ..scale(-1, 1);
    }
    final width = size.width;
    final top = size.height * 0.1;
    final height = size.height * 0.86;
    canvas
      ..scale(progress, 1)
      ..drawPath(
        Path()
          ..moveTo(-9, top + 6)
          ..quadraticBezierTo(width / 2, top - 5, width + 8, top + 2)
          ..lineTo(width + 12, top + height * 0.5)
          ..quadraticBezierTo(
            width + 14,
            top + height * 0.8,
            width + 9,
            top + height - 3,
          )
          ..quadraticBezierTo(width / 2, top + height + 5, -6, top + height - 1)
          ..lineTo(-12, top + height * 0.5)
          ..close(),
        Paint()..color = color,
      );
  }

  @override
  bool shouldRepaint(_Marker old) =>
      old.color != color ||
      old.progress != progress ||
      old.direction != direction;
}
