import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../content/drawing_words.dart';
import '../content/models.dart';
import '../content/portfolio_content.dart';
import '../theme/app_theme.dart';
import '../theme/palette.dart';
import 'drawing.dart';
import 'on_screen.dart';

/// A drawing on its own piece of paper. It plays while it is on the screen, and
/// a tap pauses it. Visitors who ask for less motion see how it ends, and can
/// still tap to play it.
class Sketch extends StatefulWidget {
  const Sketch(this.scene, {super.key, this.active = true});

  final Scene scene;

  /// An inactive drawing waits at its start.
  final bool active;

  @override
  State<Sketch> createState() => _SketchState();
}

class _SketchState extends State<Sketch> {
  /// What the visitor asked for, if anything.
  bool? _playing;

  @override
  void didUpdateWidget(Sketch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.scene.drawing != oldWidget.scene.drawing) _playing = null;
  }

  @override
  Widget build(BuildContext context) {
    final playing = _playing ?? !MediaQuery.disableAnimationsOf(context);
    return Semantics(
      image: true,
      label: context.tr(widget.scene.label),
      child: SketchPaper(
        child: Tooltip(
          message: context.tr(playing ? Ui.pause : Ui.play),
          excludeFromSemantics: true,
          child: InkWell(
            onTap: () => setState(() => _playing = !playing),
            hoverColor: Colors.transparent,
            child: Stack(
              alignment: Alignment.center,
              children: [
                PlayingDrawing(
                  widget.scene.drawing,
                  key: ValueKey(widget.scene.drawing),
                  playing: playing,
                  active: widget.active,
                ),
                if (_playing == false)
                  Icon(
                    Icons.play_circle_fill,
                    size: 56,
                    color: context.palette.accent,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The dotted paper that a drawing is made on.
class SketchPaper extends StatelessWidget {
  const SketchPaper({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Material(
      color: palette.page,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: palette.border, width: 1.5),
      ),
      child: CustomPaint(painter: _DotPainter(palette.line), child: child),
    );
  }
}

/// A drawing that repeats while it is on the screen. One that never played
/// shows how it ends.
class PlayingDrawing extends StatefulWidget {
  const PlayingDrawing(
    this.name, {
    super.key,
    this.playing = true,
    this.active = true,
  });

  final String name;
  final bool playing;

  /// Going from inactive to active starts it from the beginning.
  final bool active;

  @override
  State<PlayingDrawing> createState() => _PlayingDrawingState();
}

class _PlayingDrawingState extends State<PlayingDrawing>
    with SingleTickerProviderStateMixin {
  late final _drawing = Drawing.named(widget.name);
  late final _clock = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: ((_drawing?.seconds ?? 1) * 1000).round()),
  );
  late bool _played = widget.playing;
  bool _visible = false;

  @override
  void didUpdateWidget(PlayingDrawing oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.active && !oldWidget.active) _clock.value = 0;
    _played |= widget.playing;
    _startOrStop();
  }

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  void _startOrStop() {
    if (!widget.playing || !widget.active || !_visible) {
      _clock.stop();
    } else if (!_clock.isAnimating) {
      _clock.repeat();
    }
  }

  @override
  Widget build(BuildContext context) {
    final drawing = _drawing;
    if (drawing == null) return const SizedBox.shrink();
    return OnScreen(
      onChanged: (visible) {
        _visible = visible;
        _startOrStop();
      },
      child: RepaintBoundary(
        child: DrawingView(drawing, clock: _played ? _clock : null),
      ),
    );
  }
}

/// The small drawing on a sticky note. It moves once whenever [turn] changes.
class Doodle extends StatefulWidget {
  const Doodle(this.name, {super.key, required this.turn});

  final String name;
  final int turn;

  @override
  State<Doodle> createState() => _DoodleState();
}

class _DoodleState extends State<Doodle> with SingleTickerProviderStateMixin {
  late final _drawing = Drawing.named('doodle-${widget.name}');
  late final _clock = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: ((_drawing?.seconds ?? 1) * 1000).round()),
  );

  @override
  void didUpdateWidget(Doodle oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.turn != oldWidget.turn &&
        !MediaQuery.disableAnimationsOf(context)) {
      _clock.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final drawing = _drawing;
    if (drawing == null) return const SizedBox.shrink();
    return RepaintBoundary(child: DrawingView(drawing, clock: _clock));
  }
}

/// Paints a [Drawing] in the colors and the language of the site.
class DrawingView extends StatefulWidget {
  const DrawingView(this.drawing, {super.key, this.clock});

  final Drawing drawing;

  /// Runs from 0 to 1 over the length of the drawing. Null shows it at rest.
  final Animation<double>? clock;

  @override
  State<DrawingView> createState() => _DrawingViewState();
}

class _DrawingViewState extends State<DrawingView> {
  final _lines = <Words, TextPainter>{};

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The theme or the language changed.
    _forget();
  }

  @override
  void dispose() {
    _forget();
    super.dispose();
  }

  void _forget() {
    for (final line in _lines.values) {
      line.dispose();
    }
    _lines.clear();
  }

  TextPainter _layOut(Words words) {
    final text = context.isArabic ? inArabic(words.text) : words.text;
    final arabic = hasArabic(text);
    final color = _color(words.color, context.palette);
    TextPainter line(double size) => TextPainter(
      text: TextSpan(
        text: text,
        style: switch (words.face) {
          Lettering.pen => context.hand(size, color: color, latin: !arabic),
          Lettering.sans => context.text(size, color: color),
          Lettering.bold => context.text(
            size,
            color: color,
            weight: FontWeight.w700,
          ),
          Lettering.arabic =>
            context
                .text(size, color: color, weight: FontWeight.w700)
                .copyWith(fontFamily: 'Plex'),
        }.copyWith(letterSpacing: context.isArabic ? 0 : words.spacing),
      ),
      // The painter places the line itself.
      textAlign: TextAlign.left,
      textDirection: arabic ? TextDirection.rtl : TextDirection.ltr,
    )..layout();

    final full = line(words.size);
    // Boxes were drawn around the English words. Handwriting has more space.
    final room = words.room * (words.face == Lettering.pen ? 1.4 : 1.2);
    if (text == words.text || full.width <= room) return full;
    final fitted = line(words.size * room / full.width);
    full.dispose();
    return fitted;
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: widget.drawing.size.aspectRatio,
      child: CustomPaint(
        painter: _DrawingPainter(
          widget.drawing,
          widget.clock,
          context.palette,
          context.language,
          (words) => _lines[words] ??= _layOut(words),
        ),
      ),
    );
  }
}

Color _color(String name, Palette palette) => switch (name) {
  'ink' => palette.ink,
  'soft' => palette.muted,
  'accent' => palette.accent,
  'on_accent' => palette.onAccent,
  'mark' => Color.alphaBlend(palette.mark, palette.page),
  'sheet' => palette.page,
  'card' => palette.card,
  'line' => palette.line,
  'ok' => palette.ok,
  'ok_soft' => palette.okSoft,
  'warn' => palette.warn,
  'warn_soft' => palette.warnSoft,
  _ => Color(0xFF000000 | int.parse(name.substring(1), radix: 16)),
};

class _DrawingPainter extends CustomPainter {
  _DrawingPainter(
    this.drawing,
    this.clock,
    this.palette,
    this.language,
    this.line,
  ) : super(repaint: clock);

  final Drawing drawing;
  final Animation<double>? clock;
  final Palette palette;
  final String language;
  final TextPainter Function(Words words) line;

  @override
  void paint(Canvas canvas, Size size) {
    final second = clock == null ? null : clock!.value * drawing.seconds;
    canvas
      ..save()
      ..scale(size.width / drawing.size.width);
    _paintAll(canvas, drawing.parts, second);
    canvas.restore();
  }

  void _paintAll(Canvas canvas, List<Part> parts, double? second) {
    for (final part in parts) {
      final track = part.track;
      if (track == null) {
        _paint(canvas, part, second, 1);
        continue;
      }
      final value = track.at(second);
      switch (track.of) {
        case Moves.trim:
          if (value[0] > 0) _paint(canvas, part, second, value[0]);
        case Moves.opacity:
          if (value[0] <= 0) continue;
          final faded = value[0] < 1;
          if (faded) {
            canvas.saveLayer(
              Offset.zero & drawing.size,
              Paint()
                ..color = Color.from(
                  alpha: value[0],
                  red: 0,
                  green: 0,
                  blue: 0,
                ),
            );
          }
          _paint(canvas, part, second, 1);
          if (faded) canvas.restore();
        case Moves.transform:
          final [x, y, degrees, scaleX, scaleY, skew] = value;
          if (scaleX == 0 || scaleY == 0) continue;
          final about = track.about;
          canvas
            ..save()
            ..translate(about.dx + x, about.dy + y)
            ..rotate(degrees * math.pi / 180)
            ..scale(scaleX, scaleY)
            ..skew(0, math.tan(skew * math.pi / 180))
            ..translate(-about.dx, -about.dy);
          _paint(canvas, part, second, 1);
          canvas.restore();
      }
    }
  }

  /// Paints one part, or the first [share] of a line.
  void _paint(Canvas canvas, Part part, double? second, double share) {
    switch (part) {
      case Group(:final parts, :final place, :final clip):
        canvas.save();
        if (place != null) canvas.transform(place);
        if (clip != null) canvas.clipRRect(clip);
        _paintAll(canvas, parts, second);
        canvas.restore();
      case Shape(:final fill, :final stroke):
        if (fill != null) {
          canvas.drawPath(
            part.path,
            Paint()
              ..color = _color(fill, palette).withValues(alpha: part.fillAlpha),
          );
        }
        if (stroke != null) {
          canvas.drawPath(
            share < 1 ? part.upTo(share) : part.line,
            Paint()
              ..color = _color(
                stroke,
                palette,
              ).withValues(alpha: part.strokeAlpha)
              ..style = PaintingStyle.stroke
              ..strokeWidth = part.width
              ..strokeCap = part.round ? StrokeCap.round : StrokeCap.butt
              ..strokeJoin = part.round ? StrokeJoin.round : StrokeJoin.miter,
          );
        }
      case Words(:final at, :final anchor):
        final text = line(part);
        final rtl = text.textDirection == TextDirection.rtl;
        // What is written before our eyes starts at the other margin in Arabic.
        final written = part.track?.of == Moves.trim;
        final corner = Offset(
          written && rtl
              ? drawing.size.width - at.dx - text.width
              : at.dx - text.width * anchor,
          at.dy - text.computeDistanceToActualBaseline(TextBaseline.alphabetic),
        );
        canvas.save();
        if (share < 1) {
          final part = Size(text.width * share, text.height);
          canvas.clipRect(
            (rtl ? corner.translate(text.width - part.width, 0) : corner) &
                part,
          );
        }
        text.paint(canvas, corner);
        canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_DrawingPainter old) =>
      old.drawing != drawing ||
      old.clock != clock ||
      old.palette != palette ||
      old.language != language;
}

/// The dots of squared paper.
class _DotPainter extends CustomPainter {
  _DotPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final dot = Paint()..color = color.withValues(alpha: 0.55);
    for (var y = 20.0; y < size.height - 8; y += 20) {
      for (var x = 20.0; x < size.width - 8; x += 20) {
        canvas.drawCircle(Offset(x, y), 1, dot);
      }
    }
  }

  @override
  bool shouldRepaint(_DotPainter old) => old.color != color;
}
