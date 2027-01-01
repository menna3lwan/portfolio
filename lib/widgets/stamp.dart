import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../theme/palette.dart';

/// Words from a rubber stamp, in a double frame.
class Stamp extends StatelessWidget {
  const Stamp(
    this.text, {
    super.key,
    this.size = 15,
    this.color = Sticky.orange,
    this.tilt = -0.1,
    this.gap = 0,
    this.landed = 1,
  });

  final String text;
  final double size;
  final Color color;
  final double tilt;

  /// Without one, the two lines of the frame look like a single thick line.
  final double gap;

  /// From 0, in the air, to 1, on the paper.
  final double landed;

  @override
  Widget build(BuildContext context) {
    Widget frame(double width, double radius, double inset, Widget child) =>
        DecoratedBox(
          decoration: BoxDecoration(
            border: Border.all(color: Sticky.orange, width: width),
            borderRadius: BorderRadius.circular(radius),
          ),
          child: Padding(padding: EdgeInsets.all(inset), child: child),
        );
    return IgnorePointer(
      child: Opacity(
        opacity: landed,
        child: Transform.scale(
          scale: 2.1 - 1.1 * landed,
          child: Transform.rotate(
            angle: tilt,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: const Color(0xD9FFFFFF),
                borderRadius: BorderRadius.circular(7),
              ),
              child: frame(
                2.6,
                7,
                2.4 + gap,
                frame(
                  1,
                  4,
                  5,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Text(
                      text,
                      style: context.text(
                        size,
                        weight: FontWeight.w700,
                        color: color,
                        height: 1.2,
                        spacing: 2,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
