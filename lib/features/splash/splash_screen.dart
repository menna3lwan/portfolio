import 'dart:math' as math;
import 'dart:ui' show PathMetric;

import 'package:material_ui/material_ui.dart';

import '../../content/portfolio_content.dart';
import '../../theme/app_theme.dart';
import 'logo_paths.dart';
import 'timeline.dart';

const _ground = Color(0xFF111111);

/// Covers [child] with the logo animation, then lifts away in five panels.
///
/// The M is ruled as an outline and filled from the baseline; the Ain is
/// written beside it in one pen gesture; the two travel together and settle
/// into the logo. It is the same splash, with the same timing, as the previous
/// version of this site.
class Splash extends StatefulWidget {
  const Splash({super.key, required this.child, this.onDone});

  final Widget child;
  final VoidCallback? onDone;

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> with SingleTickerProviderStateMixin {
  /// When the panels start to lift.
  static const _liftAt = 4.3;

  late final _controller = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: (splashSeconds * 1000).round()),
    animationBehavior: AnimationBehavior.preserve,
  );
  bool _lifting = false;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      if (_lifting || _controller.value * splashSeconds < _liftAt) return;
      setState(() => _lifting = true);
    });
    _controller.forward().whenComplete(() {
      setState(() => _done = true);
      widget.onDone?.call();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Nothing moves on the page before it can be seen.
        TickerMode(enabled: _lifting, child: widget.child),
        if (!_done)
          AbsorbPointer(
            child: ExcludeSemantics(
              // Without a Material above it, text is drawn underlined.
              child: Material(
                type: MaterialType.transparency,
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) =>
                      _overlay(context, _controller.value * splashSeconds),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _overlay(BuildContext context, double now) {
    final screen = MediaQuery.sizeOf(context);
    final logoWidth = (screen.shortestSide * 0.3).clamp(120.0, 232.0);
    final fade = 1 - step(now, 3.9, 0.4, Curves.easeInSine);
    return Stack(
      fit: StackFit.expand,
      children: [
        Row(
          textDirection: TextDirection.ltr,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < 5; i++)
              Expanded(
                child: FractionalTranslation(
                  translation: Offset(
                    0,
                    -step(now, _liftAt + i * 0.055, 1.05, Curves.easeInOutExpo),
                  ),
                  // A hair wider than its slot, so no seam shows between two.
                  child: Transform.scale(
                    scaleX: 1.01,
                    child: const ColoredBox(key: Key('panel'), color: _ground),
                  ),
                ),
              ),
          ],
        ),
        Center(
          child: CustomPaint(
            size: Size(logoWidth, logoWidth * logoSize.height / logoSize.width),
            painter: LogoPainter(now),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 48,
          child: Opacity(
            opacity: fade,
            child: Text(
              context.tr(Ui.loading).toUpperCase(),
              textAlign: TextAlign.center,
              style: context.text(
                context.isArabic ? 14 : 12,
                color: const Color(0x7FFFFFFF),
                spacing: 3.6,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// One frame of the logo, [now] seconds into the splash. Coordinates are those
/// of the 297x320 artwork.
class LogoPainter extends CustomPainter {
  LogoPainter(this.now);

  final double now;

  static const _mColor = Color(0xFFECEEF0);
  static const _ainColor = Color(0xFFE24114);
  static const _shadeColor = Color(0xFFBA340E);
  static const _deepColor = Color(0xFF7E2309);

  static const _writeAt = 0.4;
  static const _writeFor = 1.65;
  static const _meetAt = _writeAt + _writeFor + 0.15;
  static const _meetFor = 1.25;

  /// The Ain as one pen stroke, and the hook flicked out at the joint.
  static final _gesture = Path()
    ..moveTo(117, 1)
    ..cubicTo(108, 6, 92, 15, 78, 24)
    ..cubicTo(64, 33, 56, 40, 40, 50)
    ..cubicTo(27, 58, 19, 68, 18, 82)
    ..cubicTo(17, 96, 26, 107, 40, 111)
    ..cubicTo(55, 115, 68, 118, 79, 120)
    ..cubicTo(87, 122, 78, 140, 70, 156)
    ..cubicTo(62, 172, 49, 188, 45, 202)
    ..cubicTo(41, 216, 42, 231, 48, 241)
    ..cubicTo(56, 254, 76, 263, 98, 267)
    ..cubicTo(125, 271, 158, 264, 186, 255)
    ..cubicTo(206, 248, 224, 235, 235, 210);
  static final _flick = Path()
    ..moveTo(80, 118)
    ..cubicTo(94, 118, 108, 110, 118, 100)
    ..cubicTo(129, 89, 140, 76, 148, 65);

  static final PathMetric _gestureMetric = _gesture.computeMetrics().single;
  static final PathMetric _flickMetric = _flick.computeMetrics().single;
  static final PathMetric _mMetric = mPath.computeMetrics().single;

  /// How far along the gesture the pen crosses the joint.
  static final double _joint = () {
    var best = double.infinity;
    var joint = 0.45;
    for (var i = 0; i <= 200; i++) {
      final at = _gestureMetric.getTangentForOffset(
        _gestureMetric.length * i / 200,
      )!;
      final distance = (at.position - const Offset(79, 120)).distance;
      if (distance < best) {
        best = distance;
        joint = i / 200;
      }
    }
    return joint;
  }();

  @override
  void paint(Canvas canvas, Size size) {
    final out = step(now, 3.9, 0.8, Curves.easeInQuad);
    _paintGlow(canvas, size, out);

    final opacity = 1 - step(now, 4.2, 0.45, Curves.easeInSine);
    if (opacity == 0) return;
    canvas.save();
    canvas.translate(size.width / 2, size.height * 0.55 - 36 * out);
    final give = step(now, _meetAt + _meetFor * 0.6, 0.8, giveCurve);
    canvas.scale((1 - 0.015 * give) * (1 - 0.05 * out));
    canvas.translate(-size.width / 2, -size.height * 0.55);
    canvas.scale(size.width / logoSize.width);
    if (opacity < 1) {
      canvas.saveLayer(null, Paint()..color = Color.fromRGBO(0, 0, 0, opacity));
    }
    _paintM(canvas);
    _paintAin(canvas);
    if (opacity < 1) canvas.restore();
    canvas.restore();
  }

  void _paintGlow(Canvas canvas, Size size, double out) {
    final gather = step(now, 0, 2, Curves.easeOutSine);
    final land = step(now, _meetAt + _meetFor * 0.45, 1.3, giveCurve);
    final opacity = gather * (1 - out);
    if (opacity == 0) return;
    // Sized from the logo: the glow is wider than the letters.
    final radius =
        size.width * 1.35 * (0.7 + 0.3 * gather + 0.12 * land - 0.15 * out);
    final center = size.center(Offset.zero);
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = RadialGradient(
          colors: [
            Color.fromRGBO(232, 70, 30, 0.22 * opacity),
            Color.fromRGBO(232, 70, 30, 0.06 * opacity),
            const Color(0x00E8461E),
          ],
          stops: const [0, 0.4, 1],
        ).createShader(Rect.fromCircle(center: center, radius: radius)),
    );
  }

  void _paintM(Canvas canvas) {
    final together = step(now, _meetAt, _meetFor, meetCurve);
    canvas.save();
    canvas.translate(112 * (1 - together), 0);

    final filled = step(now, 1.15, 0.8, Curves.easeInOutExpo);
    if (filled > 0) {
      final bounds = mPath.getBounds();
      canvas.save();
      canvas.clipRect(
        Rect.fromLTRB(
          bounds.left,
          bounds.bottom - bounds.height * filled,
          bounds.right,
          bounds.bottom,
        ),
      );
      canvas.drawPath(mPath, Paint()..color = _mColor);
      canvas.restore();
    }

    final ruled = step(now, 0.2, 1.15, ruleCurve);
    final outline = 1 - step(now, 1.6, 0.5, Curves.easeInOutSine);
    if (ruled > 0 && outline > 0) {
      canvas.drawPath(
        _mMetric.extractPath(0, _mMetric.length * ruled),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4
          ..strokeJoin = StrokeJoin.round
          ..color = _mColor.withValues(alpha: outline),
      );
    }
    canvas.restore();
  }

  void _paintAin(Canvas canvas) {
    final written = step(now, _writeAt, _writeFor, writeCurve);
    if (written == 0) return;
    final together = step(now, _meetAt, _meetFor, meetCurve);
    final settle = step(now, _meetAt, _meetFor, Curves.easeInOutSine);

    canvas.save();
    canvas.translate(-140 * (1 - together), -8 * (1 - settle));
    // Turned about a point inside the letter.
    canvas.translate(120, 160);
    canvas.rotate(-5 * math.pi / 180 * (1 - settle));
    canvas.translate(-120, -160);

    // Its shadow falls on the M as it lands.
    final shadow = step(
      now,
      _meetAt + _meetFor * 0.55,
      0.6,
      Curves.easeOutSine,
    );
    if (shadow > 0) {
      canvas.drawPath(
        ainPath.shift(const Offset(-3, 4)),
        Paint()
          ..color = Color.fromRGBO(0, 0, 0, 0.55 * shadow)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3.2),
      );
    }

    final writing = written < 1;
    if (writing) canvas.saveLayer(null, Paint());
    canvas.drawPath(ainPath, Paint()..color = _ainColor);
    canvas.save();
    canvas.clipPath(ainPath);
    for (final (path, color) in [
      (ainShadePath, _shadeColor),
      (ainDeepPath, _deepColor),
    ]) {
      canvas.drawPath(
        path,
        Paint()
          ..color = color
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.6),
      );
    }
    canvas.restore();

    if (writing) {
      // Keep only what the pen has passed over.
      canvas.saveLayer(null, Paint()..blendMode = BlendMode.dstIn);
      final pen = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 46
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      canvas.drawPath(
        _gestureMetric.extractPath(0, _gestureMetric.length * written),
        pen,
      );
      final flicked = ((written - _joint) / 0.2).clamp(0.0, 1.0);
      if (flicked > 0) {
        final amount = Curves.easeInOutSine.transform(flicked);
        canvas.drawPath(
          _flickMetric.extractPath(0, _flickMetric.length * amount),
          pen,
        );
      }
      canvas
        ..restore()
        ..restore();
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(LogoPainter old) => old.now != now;
}
