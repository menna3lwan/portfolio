import 'dart:math' as math;
import 'dart:ui' show PointerDeviceKind;

import 'package:material_ui/material_ui.dart';

import '../../content/models.dart';
import '../../content/portfolio_content.dart';
import '../../theme/app_theme.dart';
import '../../widgets/buttons.dart';
import '../../widgets/hand.dart';
import '../../widgets/paper.dart';

/// Notes that flip on tap. With a mouse or pen they can also be dragged around
/// the wall; touch is left alone so that swiping keeps scrolling the page.
class StickyWall extends StatefulWidget {
  const StickyWall({super.key});

  @override
  State<StickyWall> createState() => _StickyWallState();
}

class _StickyWallState extends State<StickyWall> {
  static const _top = 40.0;
  static const _bottom = 56.0;

  final _moved = <int, Offset>{};
  final _flipped = <int>{};

  /// Paint order; the last note touched is on top.
  final _order = List<int>.generate(stickyNotes.length, (i) => i);

  void _tidy() => setState(() {
    _moved.clear();
    _flipped.clear();
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHead(kicker: Ui.notesKicker, title: Ui.notesTitle),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: HandText(context.tr(Ui.notesHint), size: 26)),
            const SizedBox(width: 12),
            AppChip(
              key: const Key('tidy'),
              onPressed: _tidy,
              child: Text(context.tr(Ui.tidy)),
            ),
          ],
        ),
        LayoutBuilder(builder: _buildWall),
      ],
    );
  }

  Widget _buildWall(BuildContext context, BoxConstraints constraints) {
    final width = constraints.maxWidth;
    final columns = width >= 900
        ? 6
        : width >= 500
        ? 3
        : 2;
    final gap = width < 500 ? 16.0 : 24.0;
    final size = (width - gap * (columns - 1)) / columns;
    final rows = (stickyNotes.length / columns).ceil();
    final height = _top + rows * size + (rows - 1) * gap + _bottom;
    final rtl = Directionality.of(context) == TextDirection.rtl;

    Offset home(int index) {
      final column = index % columns;
      final visual = rtl ? columns - 1 - column : column;
      return Offset(
        visual * (size + gap),
        _top + (index ~/ columns) * (size + gap),
      );
    }

    Offset clamp(Offset position) => Offset(
      position.dx.clamp(0, math.max(0, width - size)),
      position.dy.clamp(0, math.max(0, height - size)),
    );

    return SizedBox(
      height: height,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          for (final index in _order)
            Builder(
              key: ValueKey(index),
              builder: (context) {
                final position = clamp(
                  home(index) + (_moved[index] ?? Offset.zero),
                );
                return Positioned(
                  left: position.dx,
                  top: position.dy,
                  width: size,
                  height: size,
                  child: _Note(
                    note: stickyNotes[index],
                    index: index,
                    flipped: _flipped.contains(index),
                    onFlip: () => setState(() {
                      if (!_flipped.remove(index)) _flipped.add(index);
                    }),
                    onDragStart: () => setState(() {
                      _order
                        ..remove(index)
                        ..add(index);
                    }),
                    onDrag: (delta) => setState(() {
                      final current =
                          home(index) + (_moved[index] ?? Offset.zero);
                      _moved[index] = clamp(current + delta) - home(index);
                    }),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note({
    required this.note,
    required this.index,
    required this.flipped,
    required this.onFlip,
    required this.onDragStart,
    required this.onDrag,
  });

  final StickyNote note;
  final int index;
  final bool flipped;
  final VoidCallback onFlip;
  final VoidCallback onDragStart;
  final ValueChanged<Offset> onDrag;

  static const _colours = [
    (Color(0xFFFFD9CC), Color(0xFF101010)),
    (Color(0xFFE04010), Color(0xFFFFFFFF)),
    (Color(0xFFFFF1B8), Color(0xFF101010)),
    (Color(0xFF262321), Color(0xFFFFFFFF)),
  ];
  static const _paperBack = (Color(0xFFFFFAF6), Color(0xFF101010));
  static const _tilts = [-0.05, 0.043, -0.017];

  @override
  Widget build(BuildContext context) {
    final colours = _colours[index % _colours.length];
    final size = MediaQuery.sizeOf(context).width < 520 ? 26.0 : 30.0;
    return GestureDetector(
      supportedDevices: const {
        PointerDeviceKind.mouse,
        PointerDeviceKind.stylus,
        PointerDeviceKind.trackpad,
      },
      onPanStart: (_) => onDragStart(),
      onPanUpdate: (details) => onDrag(details.delta),
      child: Transform.rotate(
        angle: _tilts[index % _tilts.length],
        child: Semantics(
          button: true,
          label: context.tr(flipped ? note.back : note.front),
          child: InkWell(
            onTap: onFlip,
            mouseCursor: SystemMouseCursors.grab,
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: flipped ? math.pi : 0),
              duration: MediaQuery.disableAnimationsOf(context)
                  ? Duration.zero
                  : const Duration(milliseconds: 450),
              curve: Curves.easeInOut,
              builder: (context, angle, _) {
                final back = angle > math.pi / 2;
                final (paper, ink) = back && index.isOdd ? _paperBack : colours;
                return Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.0015)
                    // Past halfway, turn back so the text is not mirrored.
                    ..rotateY(back ? angle - math.pi : angle),
                  child: Stack(
                    clipBehavior: Clip.none,
                    fit: StackFit.expand,
                    children: [
                      DecoratedBox(
                        decoration: BoxDecoration(
                          color: paper,
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x26000000),
                              blurRadius: 16,
                              offset: Offset(4, 8),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Center(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxWidth: 150,
                                ),
                                child: ExcludeSemantics(
                                  child: Text(
                                    context.tr(back ? note.back : note.front),
                                    textAlign: TextAlign.center,
                                    style: context.hand(
                                      back ? size - 7 : size + 2,
                                      color: ink,
                                      height: 1.05,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const Positioned(
                        top: -9,
                        left: 0,
                        right: 0,
                        child: Center(child: Tape(width: 64, height: 20)),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
