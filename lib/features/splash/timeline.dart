import 'package:flutter/animation.dart';

/// A curve made of cubic Bezier segments from (0, 0) to (1, 1). Each segment is
/// `[x1, y1, x2, y2, x, y]`, as in an SVG `C` command.
class SegmentedCurve extends Curve {
  const SegmentedCurve(this.segments);

  final List<List<double>> segments;

  static double _bezier(double a, double b, double c, double d, double t) {
    final u = 1 - t;
    return u * u * u * a +
        3 * u * u * t * b +
        3 * u * t * t * c +
        t * t * t * d;
  }

  /// Curve.transform insists on ending at 1, which [giveCurve] does not.
  @override
  double transform(double t) => _at(t.clamp(0.0, 1.0));

  double _at(double t) {
    var x0 = 0.0;
    var y0 = 0.0;
    for (final [x1, y1, x2, y2, x, y] in segments) {
      if (t <= x) {
        var low = 0.0;
        var high = 1.0;
        for (var i = 0; i < 24; i++) {
          final mid = (low + high) / 2;
          if (_bezier(x0, x1, x2, x, mid) < t) {
            low = mid;
          } else {
            high = mid;
          }
        }
        return _bezier(y0, y1, y2, y, low);
      }
      x0 = x;
      y0 = y;
    }
    return 1;
  }
}

/// The pen: lands softly, moves evenly round the loop, runs out along the tail.
const writeCurve = SegmentedCurve([
  [0.16, 0, 0.26, 0.2, 0.38, 0.38],
  [0.54, 0.62, 0.62, 0.86, 1, 1],
]);

/// Ruling the M's outline.
const ruleCurve = SegmentedCurve([
  [0.3, 0, 0.25, 0.3, 0.45, 0.55],
  [0.62, 0.78, 0.72, 1, 1, 1],
]);

/// The letters coming together, passing their mark by a hair.
const meetCurve = SegmentedCurve([
  [0.34, 0, 0.28, 0.62, 0.56, 0.9],
  [0.68, 1.02, 0.8, 1.012, 1, 1],
]);

/// There and back: the small give as they land.
const giveCurve = SegmentedCurve([
  [0.2, 0.6, 0.34, 1, 0.5, 1],
  [0.66, 1, 0.8, 0, 1, 0],
]);

const splashSeconds = 5.6;

/// Progress, 0 to 1, of the step that starts at [start] seconds and lasts
/// [duration], at time [now].
double step(double now, double start, double duration, [Curve? curve]) {
  final t = ((now - start) / duration).clamp(0.0, 1.0);
  // giveCurve ends where it began, which Curve.transform does not allow for.
  return curve?.transform(t) ?? t;
}
