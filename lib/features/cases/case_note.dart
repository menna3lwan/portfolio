import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../content/cases.dart';
import '../../theme/app_theme.dart';
import '../../theme/palette.dart';
import '../../widgets/sketch.dart';

/// One question on a sticky note. An open one is turned over and names the
/// answer.
class CaseNote extends StatefulWidget {
  const CaseNote({
    super.key,
    required this.index,
    required this.color,
    required this.open,
    required this.faded,
    required this.turn,
    required this.onTap,
    this.cursor = SystemMouseCursors.click,
  });

  /// The size it is designed at. It grows and shrinks as a whole.
  static const size = Size(134, 124);

  final int index;
  final Color color;
  final bool open;

  /// The search is looking for something else.
  final bool faded;

  /// The index of the note whose doodle moves.
  final ValueListenable<int?> turn;
  final VoidCallback onTap;
  final MouseCursor cursor;

  @override
  State<CaseNote> createState() => _CaseNoteState();
}

class _CaseNoteState extends State<CaseNote> {
  static const _tilts = [-1.6, 1.2, 0.8, -1, 1.5, -1.4, 1, -1.2, 1.4, -0.8];

  /// Counts the times the doodle moved.
  int _moves = 0;
  bool _hovered = false;
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    widget.turn.addListener(_takeTurn);
  }

  @override
  void didUpdateWidget(CaseNote oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.turn != oldWidget.turn) {
      oldWidget.turn.removeListener(_takeTurn);
      widget.turn.addListener(_takeTurn);
    }
  }

  @override
  void dispose() {
    widget.turn.removeListener(_takeTurn);
    super.dispose();
  }

  void _takeTurn() {
    if (widget.turn.value == widget.index) setState(() => _moves++);
  }

  @override
  Widget build(BuildContext context) {
    final item = cases[widget.index];
    final question = context.tr(item.question);
    final name = context.tr(item.name);
    final still = MediaQuery.disableAnimationsOf(context);
    final quick = still ? Duration.zero : const Duration(milliseconds: 160);
    return Semantics(
      button: true,
      expanded: widget.open,
      label: '${question.replaceAll('\n', ' ')} $name',
      child: InkWell(
        onTap: widget.onTap,
        onHover: (hovered) => setState(() {
          _hovered = hovered;
          if (hovered) _moves++;
        }),
        onFocusChange: (focused) => setState(() => _focused = focused),
        mouseCursor: widget.cursor,
        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        child: ExcludeSemantics(
          child: AnimatedOpacity(
            opacity: widget.faded ? 0.3 : 1,
            duration: quick,
            child: AnimatedScale(
              scale: _hovered || _focused ? 1.06 : 1,
              duration: quick,
              child: Transform.rotate(
                angle: _tilts[widget.index % _tilts.length] * math.pi / 180,
                child: FittedBox(
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(end: widget.open ? math.pi : 0),
                    duration: still
                        ? Duration.zero
                        : const Duration(milliseconds: 450),
                    curve: Curves.easeInOut,
                    builder: (context, angle, _) {
                      final back = angle > math.pi / 2;
                      return Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.identity()
                          ..setEntry(3, 2, 0.0015)
                          // Past halfway, turn back so the text is not
                          // mirrored.
                          ..rotateY(back ? angle - math.pi : angle),
                        child: CustomPaint(
                          size: CaseNote.size,
                          painter: _NotePainter(
                            back ? Sticky.orange : widget.color,
                          ),
                          child: SizedBox.fromSize(
                            size: CaseNote.size,
                            child: back
                                ? _name(context, name)
                                : _front(context, item.doodle, question),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _front(BuildContext context, String doodle, String question) {
    // Arabic handwriting reaches further above and below its line.
    final (top, height, style) = context.isArabic
        ? (58.0, 50.0, context.hand(20, color: Sticky.ink, height: 1.26))
        : (64.0, 42.0, context.hand(20, color: Sticky.ink, height: 0.95));
    return Stack(
      children: [
        Positioned(
          left: 45,
          top: 22,
          width: 44,
          height: 40,
          child: Doodle(doodle, turn: _moves),
        ),
        Positioned(
          left: 12,
          right: 12,
          top: top,
          height: height,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(question, textAlign: TextAlign.center, style: style),
          ),
        ),
      ],
    );
  }

  /// A word on each line, all of them smaller if one is too long for the note.
  Widget _name(BuildContext context, String name) => Padding(
    padding: const EdgeInsets.fromLTRB(14, 20, 14, 18),
    child: Center(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          name.replaceAll(' ', '\n'),
          textAlign: TextAlign.center,
          style: context.hand(26, color: Colors.white, height: 1, latin: true),
        ),
      ),
    ),
  );
}

/// The paper, its shadow and the tape that holds it. The lower edge lifts a
/// little.
class _NotePainter extends CustomPainter {
  _NotePainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..drawPath(
        Path()
          ..moveTo(10, 16)
          ..lineTo(124, 16)
          ..lineTo(126, 117)
          ..quadraticBezierTo(68, 110, 10, 118)
          ..close(),
        Paint()..color = const Color(0x2B000000),
      )
      ..drawPath(
        Path()
          ..moveTo(7, 11)
          ..lineTo(127, 11)
          ..lineTo(127, 107)
          ..quadraticBezierTo(67, 112, 7, 112)
          ..close(),
        Paint()..color = color,
      )
      ..drawPath(
        Path()
          ..moveTo(45, 4)
          ..relativeLineTo(44, -1.5)
          ..relativeLineTo(0.6, 14)
          ..relativeLineTo(-44, 1.5)
          ..close(),
        Paint()
          ..color = (color == Sticky.orange ? Sticky.peach : Sticky.orange)
              .withValues(alpha: 0.34),
      );
  }

  @override
  bool shouldRepaint(_NotePainter old) => old.color != color;
}
