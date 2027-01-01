import 'package:material_ui/material_ui.dart';

import '../content/models.dart';
import '../theme/app_theme.dart';

/// A slightly tilted handwritten line.
class HandText extends StatelessWidget {
  const HandText(
    this.text, {
    super.key,
    this.size = 30,
    this.tilt = -0.035,
    this.color,
    this.textAlign,
  });

  final String text;
  final double size;
  final double tilt;
  final Color? color;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: tilt,
      child: Text(
        text,
        textAlign: textAlign,
        style: context.hand(size, color: color),
      ),
    );
  }
}

/// A handwritten note with a hand-drawn arrow pointing at what follows.
class ArrowNote extends StatelessWidget {
  const ArrowNote(this.text, {super.key, this.size = 30, this.center = false});

  final String text;
  final double size;
  final bool center;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: center
          ? MainAxisAlignment.center
          : MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Flexible(child: HandText(text, size: size)),
        const SizedBox(width: 6),
        ExcludeSemantics(
          child: Transform.translate(
            offset: const Offset(0, 8),
            child: CustomPaint(
              size: const Size(44, 34),
              painter: _ArrowPainter(
                context.palette.accent,
                mirrored: context.isArabic,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ArrowPainter extends CustomPainter {
  _ArrowPainter(this.color, {required this.mirrored});

  final Color color;
  final bool mirrored;

  @override
  void paint(Canvas canvas, Size size) {
    if (mirrored) {
      canvas
        ..translate(size.width, 0)
        ..scale(-1, 1);
    }
    final pen = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(
      Path()
        ..moveTo(3, 5)
        ..cubicTo(21, 1, 33, 10, 36, 27)
        ..moveTo(27, 22)
        ..lineTo(36, 29)
        ..lineTo(40, 18),
      pen,
    );
  }

  @override
  bool shouldRepaint(_ArrowPainter old) =>
      old.color != color || old.mirrored != mirrored;
}

class _Scribble extends CustomPainter {
  _Scribble(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawPath(
      Path()
        ..moveTo(2, 8)
        ..cubicTo(30, 2, 52, 11, 78, 6)
        ..cubicTo(98, 2, 114, 3, 130, 5),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_Scribble old) => old.color != color;
}

/// Handwritten kicker, heading, scribbled underline and optional subtitle.
class SectionHead extends StatelessWidget {
  const SectionHead({
    super.key,
    required this.kicker,
    required this.title,
    this.subtitle,
    this.center = false,
  });

  final Tx kicker;
  final Tx title;
  final Tx? subtitle;
  final bool center;

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 600;
    final align = center ? TextAlign.center : TextAlign.start;
    return Column(
      crossAxisAlignment: center
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        HandText(context.tr(kicker), size: 28, textAlign: align),
        const SizedBox(height: 10),
        Semantics(
          header: true,
          child: Text(
            context.tr(title),
            textAlign: align,
            style: context.text(
              narrow ? 30 : 44,
              weight: FontWeight.w700,
              height: 1.2,
              spacing: -0.8,
            ),
          ),
        ),
        const SizedBox(height: 4),
        ExcludeSemantics(
          child: CustomPaint(
            size: const Size(132, 12),
            painter: _Scribble(context.palette.accent),
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 10),
          Text(
            context.tr(subtitle!),
            textAlign: align,
            style: context.text(16, color: context.palette.muted),
          ),
        ],
      ],
    );
  }
}
