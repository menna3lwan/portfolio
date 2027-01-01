import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../content/portfolio_content.dart';
import '../../theme/app_theme.dart';
import '../../theme/palette.dart';
import '../../widgets/entrance.dart';
import '../../widgets/on_screen.dart';
import '../../widgets/paper.dart';
import '../../widgets/stamp.dart';

/// JOBY in a taped print. Once the visitor gets here, the phone slides up and
/// the stamp lands. The pictures are not downloaded before the print is close.
class JobyPrint extends StatefulWidget {
  const JobyPrint({super.key});

  @override
  State<JobyPrint> createState() => _JobyPrintState();
}

class _JobyPrintState extends State<JobyPrint> {
  bool _near = false;
  bool _seen = false;

  @override
  Widget build(BuildContext context) {
    return OnScreen(
      ahead: 600,
      onChanged: (near) => setState(() => _near |= near),
      child: OnScreen(
        ahead: -160,
        onChanged: (seen) => setState(() => _seen |= seen),
        // Entrances below wait for it.
        child: TickerMode(
          enabled: _seen,
          child: Tilted(
            degrees: 1.2,
            builder: (context, hovered) => Stack(
              clipBehavior: Clip.none,
              children: [
                PhotoPrint(
                  photo: Semantics(
                    image: true,
                    label: context.tr(Ui.jobyPhoto),
                    child: _Screens(loaded: _near, lifted: hovered),
                  ),
                  caption: 'JOBY',
                  size: 30,
                  latin: true,
                ),
                const PositionedDirectional(top: -13, start: 32, child: Tape()),
                PositionedDirectional(
                  bottom: 30,
                  start: -14,
                  child: Entrance(
                    delay: const Duration(milliseconds: 750),
                    duration: const Duration(milliseconds: 380),
                    curve: Curves.easeInCubic,
                    builder: (context, landed) => Stamp(
                      context.tr(Ui.collabStamp),
                      color: Palette.light.accent,
                      gap: 2.7,
                      landed: landed,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The website in a browser, and on a phone in front of it.
class _Screens extends StatelessWidget {
  const _Screens({required this.loaded, required this.lifted});

  /// The size it is designed at. It grows and shrinks as a whole.
  static const _size = Size(616, 416);

  final bool loaded;
  final bool lifted;

  @override
  Widget build(BuildContext context) {
    final lean = (context.isArabic ? -1 : 1) * math.pi / 180;
    return AspectRatio(
      aspectRatio: _size.aspectRatio,
      child: FittedBox(
        child: SizedBox.fromSize(
          size: _size,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Palette.light.shotStart, Palette.light.shotEnd],
              ),
            ),
            child: Stack(
              clipBehavior: Clip.antiAlias,
              children: [
                PositionedDirectional(
                  top: 33,
                  start: 31,
                  width: 517,
                  child: Transform.rotate(
                    angle: -2 * lean,
                    child: _device(
                      radius: 10,
                      edge: const BorderSide(
                        color: Color(0xFF17243A),
                        width: 2,
                      ),
                      child: Column(
                        children: [
                          const _BrowserBar(),
                          _picture(context, 'web', 1262 / 800),
                        ],
                      ),
                    ),
                  ),
                ),
                PositionedDirectional(
                  bottom: -29,
                  end: 28,
                  width: 145,
                  child: Entrance(
                    delay: const Duration(milliseconds: 100),
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeOutCubic,
                    builder: (context, risen) => FractionalTranslation(
                      translation: Offset(0, 0.7 * (1 - risen)),
                      child: AnimatedSlide(
                        offset: Offset(0, lifted ? -0.03 : 0),
                        duration: MediaQuery.disableAnimationsOf(context)
                            ? Duration.zero
                            : const Duration(milliseconds: 250),
                        child: Transform.rotate(
                          angle: 4 * lean,
                          child: _device(
                            radius: 14,
                            edge: const BorderSide(
                              color: Color(0xFF151515),
                              width: 4,
                            ),
                            child: _picture(context, 'phone', 420 / 840),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _device({
    required double radius,
    required BorderSide edge,
    required Widget child,
  }) {
    final corners = BorderRadius.circular(radius);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: corners,
        boxShadow: const [
          BoxShadow(
            color: Color(0x3D3C1405),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: Colors.white,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: corners, side: edge),
        child: Padding(padding: EdgeInsets.all(edge.width), child: child),
      ),
    );
  }

  Widget _picture(BuildContext context, String device, double ratio) =>
      AspectRatio(
        aspectRatio: ratio,
        child: loaded
            ? Image.asset(
                'assets/images/joby-$device-${context.language}.webp',
                fit: BoxFit.cover,
                filterQuality: FilterQuality.medium,
                // It lies at an angle.
                isAntiAlias: true,
                gaplessPlayback: true,
                excludeFromSemantics: true,
              )
            : null,
      );
}

/// The top of a browser window, with its three buttons.
class _BrowserBar extends StatelessWidget {
  const _BrowserBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 20,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: const BoxDecoration(
        color: Color(0xFFF5F5F5),
        border: Border(bottom: BorderSide(color: Color(0xFFE3E3E3))),
      ),
      child: const Row(
        // On the left in both languages.
        textDirection: TextDirection.ltr,
        spacing: 5,
        children: [
          Icon(Icons.circle, size: 7, color: Color(0xFFEF6B5E)),
          Icon(Icons.circle, size: 7, color: Color(0xFFF2BD4B)),
          Icon(Icons.circle, size: 7, color: Color(0xFF5CC269)),
        ],
      ),
    );
  }
}
