import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

import '../../content/models.dart';
import '../../content/portfolio_content.dart';
import '../../theme/app_theme.dart';
import '../../theme/palette.dart';
import '../../widgets/buttons.dart';
import '../../widgets/drawing.dart';
import '../../widgets/layout.dart';
import '../../widgets/on_screen.dart';
import '../../widgets/paper.dart';
import '../../widgets/sketch.dart';
import '../../widgets/stamp.dart';
import 'review_controller.dart';

/// A toy that puts the visitor at my desk: the jobs of the morning lie on a
/// pile, and each one is published or thrown away.
class ReviewDesk extends StatefulWidget {
  const ReviewDesk({super.key, this.fill = false});

  /// Whether the card takes all the height it is given.
  final bool fill;

  @override
  State<ReviewDesk> createState() => _ReviewDeskState();
}

class _ReviewDeskState extends State<ReviewDesk>
    with SingleTickerProviderStateMixin {
  final _review = ReviewController();
  late final _clock = AnimationController(vsync: this);
  final _pile = GlobalKey();
  final _bin = GlobalKey();
  final _rows = [
    for (var i = 0; i <= jobNotes.where((note) => note.real).length; i++)
      GlobalKey(),
  ];

  /// What the paper on top of the pile goes through while the clock runs.
  List<_Pose> _poses = const [_Pose()];

  /// The middle of the place it is on its way to, seen from its own.
  Offset _target = Offset.zero;
  bool _busy = false;

  /// Counts the times the alarm rang and the bin opened.
  int _rings = 0;
  int _throws = 0;

  @override
  void dispose() {
    _clock.dispose();
    _review.dispose();
    super.dispose();
  }

  Future<void> _move(List<_Pose> poses) async {
    _poses = poses;
    if (MediaQuery.disableAnimationsOf(context)) {
      _clock.value = 1;
      return;
    }
    _clock.duration = Duration(milliseconds: poses.last.at);
    await _clock.forward(from: 0);
  }

  /// The place of [key] on the page, measured from the middle of the pile.
  Rect _seenFromPile(GlobalKey key) {
    final pile = _pile.currentContext!.findRenderObject()! as RenderBox;
    final box = key.currentContext!.findRenderObject()! as RenderBox;
    Offset seen(Offset corner) => pile.globalToLocal(box.localToGlobal(corner));
    return Rect.fromPoints(
      seen(Offset.zero),
      seen(box.size.bottomRight(Offset.zero)),
    ).shift(-pile.size.center(Offset.zero));
  }

  Future<void> _decide({required bool publish}) async {
    if (_busy) return;
    setState(() => _busy = true);
    final outcome = _review.decide(publish: publish);
    if (outcome == Outcome.live) {
      await _move(_stamped);
      final row = _seenFromPile(_rows[_review.online.length]);
      _target = row.center;
      await _move(_toSite(row.width / _paper.width));
    } else {
      if (publish) await _move(_refused);
      setState(() => _throws++);
      _target = _seenFromPile(_bin).center;
      await _move(_toBin);
    }
    _review.settle(outcome);
    setState(() => _busy = false);
    await _move(_dealt);
  }

  void _restart() {
    _review.restart();
    _move(_dealt);
  }

  @override
  Widget build(BuildContext context) {
    return PaperCard(
      padding: EdgeInsets.all(isCompact(context) ? 18 : 24),
      child: ListenableBuilder(
        listenable: _review,
        builder: (context, _) {
          final stage = OnScreen(
            ahead: -120,
            onChanged: (visible) {
              if (visible) setState(() => _rings++);
            },
            child: _stage(context),
          );
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                context.tr(Ui.deskTitle),
                style: context.text(19, weight: FontWeight.w700, height: 1.35),
              ),
              const SizedBox(height: 6),
              Text(
                context.tr(Ui.deskText),
                style: context.text(16, color: context.palette.body),
              ),
              const SizedBox(height: 18),
              if (widget.fill) Expanded(child: stage) else stage,
              const SizedBox(height: 10),
              _reply(context),
              _choice(context),
            ],
          );
        },
      ),
    );
  }

  Widget _stage(BuildContext context) {
    final site = _MiniSite(titles: _review.online, rows: _rows);
    // The website comes first, so that a job flies over it and not behind it.
    if (MediaQuery.sizeOf(context).width < 560) {
      return SketchPaper(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            verticalDirection: VerticalDirection.up,
            spacing: 18,
            children: [site, _desk(context)],
          ),
        ),
      );
    }
    return SketchPaper(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
        child: Row(
          crossAxisAlignment: widget.fill
              ? CrossAxisAlignment.stretch
              : CrossAxisAlignment.center,
          textDirection: context.isArabic
              ? TextDirection.ltr
              : TextDirection.rtl,
          spacing: 22,
          children: [
            Expanded(flex: 25, child: Center(child: site)),
            Expanded(flex: 29, child: _desk(context)),
          ],
        ),
      ),
    );
  }

  Widget _desk(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 232),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          PositionedDirectional(
            top: 0,
            start: 0,
            child: Row(
              spacing: 6,
              children: [
                SizedBox(width: 46, child: Doodle('alarm', turn: _rings)),
                Text('9:00', style: context.hand(27, height: 1, latin: true)),
              ],
            ),
          ),
          PositionedDirectional(
            bottom: -4,
            start: 2,
            width: 46,
            child: KeyedSubtree(
              key: _bin,
              child: Doodle('bin', turn: _throws),
            ),
          ),
          Padding(
            // Beside the bin and below the clock.
            padding: const EdgeInsetsDirectional.only(top: 30, start: 36),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: SizedBox.fromSize(
                key: _pile,
                size: _paper,
                child: _pileOf(context, _review.job),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _pileOf(BuildContext context, JobNote? job) {
    if (job == null) {
      return const Center(
        child: SizedBox(width: 92, child: Doodle('cup', turn: 0)),
      );
    }
    final pink = _review.number.isEven;
    return Stack(
      clipBehavior: Clip.none,
      fit: StackFit.expand,
      children: [
        if (_review.waiting > 1)
          const _Sheet(color: Color(0xFFFFE6A0), degrees: 4),
        if (_review.waiting > 0)
          const _Sheet(color: Color(0xFFFFC9B8), degrees: -4.5),
        Semantics(
          container: true,
          liveRegion: true,
          child: AnimatedBuilder(
            animation: _clock,
            builder: (context, _) => _note(
              job,
              _Pose.during(_poses, _clock.value, lies: pink ? 1.4 : -1.5),
              pink ? Sticky.peach : Sticky.yellow,
            ),
          ),
        ),
      ],
    );
  }

  Widget _note(JobNote job, _Pose pose, Color color) {
    final place = _target * pose.way;
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.translationValues(place.dx, place.dy - pose.lift, 0)
        ..rotateZ(pose.degrees! * math.pi / 180)
        ..scaleByDouble(pose.width, pose.height, 1, 1),
      child: Opacity(
        opacity: pose.opacity,
        // The paper does not grow with the text.
        child: MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.25,
          child: _Note(job, color: color, curl: pose.curl, stamp: pose.stamp),
        ),
      ),
    );
  }

  Widget _reply(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 480;
    final reply = _review.reply;
    return Semantics(
      liveRegion: true,
      child: Container(
        // The buttons below it stay where they are.
        constraints: BoxConstraints(minHeight: compact ? 66 : 44),
        alignment: AlignmentDirectional.centerStart,
        child: reply == null
            ? null
            : Text(
                context.tr(reply.$1),
                style: context.hand(
                  compact ? 25 : 27,
                  color: reply.good
                      ? context.palette.ok
                      : context.palette.accent,
                ),
              ),
      ),
    );
  }

  Widget _choice(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 480;
    final done = _review.job == null;
    Widget place(Widget button) => compact ? Expanded(child: button) : button;
    return AnimatedOpacity(
      opacity: _busy ? 0.55 : 1,
      duration: const Duration(milliseconds: 120),
      child: Row(
        spacing: 12,
        children: [
          // One button that changes its mind, so it keeps the focus.
          place(
            AppButton(
              key: const Key('publish'),
              label: context.tr(done ? Ui.startAgain : Ui.publish),
              onPressed: done ? _restart : () => _decide(publish: true),
            ),
          ),
          if (!done) ...[
            place(
              AppButton(
                key: const Key('throwAway'),
                label: context.tr(Ui.throwAway),
                outlined: true,
                onPressed: () => _decide(publish: false),
              ),
            ),
            if (!compact) ...[
              const Spacer(),
              Text(
                '${_review.number} / ${jobNotes.length}',
                textDirection: TextDirection.ltr,
                style: context.hand(
                  24,
                  color: context.palette.muted,
                  latin: true,
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }
}

// ------------------------------------------------------------------- motion

const _paper = Size(206, 168);

/// Where a moving paper is at one moment, and how it looks.
class _Pose {
  const _Pose({
    this.at = 0,
    this.way = 0,
    this.lift = 0,
    this.width = 1,
    this.height = 1,
    this.degrees,
    this.curl = 0,
    this.opacity = 1,
    this.stamp = 0,
    this.ease = Curves.linear,
  });

  /// Milliseconds after the start.
  final int at;

  /// The part of the way to its target, and how far it is above that line.
  final double way;
  final double lift;
  final double width;
  final double height;

  /// Null is the angle it lies at.
  final double? degrees;

  /// From 0, flat, to 1, a ball.
  final double curl;
  final double opacity;

  /// How close the stamp is, from 0, out of sight, to 1, on the paper.
  final double stamp;

  /// How it gets here from the pose before it.
  final Curve ease;

  /// The pose after the part [t] of the time that [poses] take. [lies] is the
  /// angle of the paper on the pile.
  static _Pose during(List<_Pose> poses, double t, {required double lies}) {
    final now = t * poses.last.at;
    final next = math.max(1, poses.indexWhere((pose) => pose.at >= now));
    final a = poses[next - 1];
    final b = poses[math.min(next, poses.length - 1)];
    final part = a == b ? 0.0 : b.ease.transform((now - a.at) / (b.at - a.at));
    double mix(double Function(_Pose) value) =>
        lerpDouble(value(a), value(b), part)!;
    return _Pose(
      way: mix((pose) => pose.way),
      lift: mix((pose) => pose.lift),
      width: mix((pose) => pose.width),
      height: mix((pose) => pose.height),
      degrees: mix((pose) => pose.degrees ?? lies),
      curl: mix((pose) => pose.curl),
      opacity: mix((pose) => pose.opacity),
      stamp: mix((pose) => pose.stamp),
    );
  }
}

/// A new paper lands on the pile.
const _dealt = [
  _Pose(lift: 46, opacity: 0),
  _Pose(at: 320, ease: Curves.easeOutCubic),
];

/// The stamp lands, and there is a moment to read it.
const _stamped = [
  _Pose(),
  _Pose(at: 300, stamp: 1, ease: Curves.easeInCubic),
  _Pose(at: 680, stamp: 1),
];

/// Over the edge of the desk and into a row [size] times as wide.
List<_Pose> _toSite(double size) => [
  const _Pose(stamp: 1),
  const _Pose(
    at: 310,
    way: 0.45,
    lift: 34,
    width: 0.8,
    height: 0.8,
    degrees: 5,
    stamp: 1,
    ease: Curves.easeIn,
  ),
  _Pose(
    at: 620,
    way: 1,
    width: size * 0.7,
    height: size * 0.22,
    degrees: 0,
    opacity: 0.2,
    stamp: 1,
    ease: Curves.easeOut,
  ),
];

/// It shakes its head.
const _refused = [
  _Pose(),
  _Pose(at: 84, degrees: -5),
  _Pose(at: 168, degrees: 5),
  _Pose(at: 252, degrees: -4),
  _Pose(at: 336, degrees: 4),
  _Pose(at: 420),
];

/// Crumpled up and thrown away, and a moment to see that it is gone.
const _toBin = [
  _Pose(),
  _Pose(
    at: 260,
    width: 0.62,
    height: 0.62,
    degrees: 40,
    curl: 0.6,
    ease: Curves.easeIn,
  ),
  _Pose(
    at: 590,
    way: 1,
    lift: 46,
    width: 0.2,
    height: 0.2,
    degrees: 200,
    curl: 1,
  ),
  _Pose(
    at: 720,
    way: 1,
    width: 0.08,
    height: 0.08,
    degrees: 260,
    curl: 1,
    opacity: 0,
    ease: Curves.easeIn,
  ),
  _Pose(
    at: 860,
    way: 1,
    width: 0.08,
    height: 0.08,
    degrees: 260,
    curl: 1,
    opacity: 0,
  ),
];

// -------------------------------------------------------------------- papers

/// A paper further down the pile.
class _Sheet extends StatelessWidget {
  const _Sheet({required this.color, required this.degrees});

  final Color color;
  final double degrees;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: degrees * math.pi / 180,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color,
          boxShadow: const [
            BoxShadow(
              color: Color(0x1F000000),
              blurRadius: 6,
              offset: Offset(1, 3),
            ),
          ],
        ),
      ),
    );
  }
}

/// A job on sticky paper.
class _Note extends StatelessWidget {
  const _Note(
    this.job, {
    required this.color,
    required this.curl,
    required this.stamp,
  });

  final JobNote job;
  final Color color;
  final double curl;
  final double stamp;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      fit: StackFit.expand,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(12, 14, 12, 10),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(curl * _paper.height / 2),
            boxShadow: const [
              BoxShadow(
                color: Color(0x29000000),
                blurRadius: 12,
                offset: Offset(2, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                context.tr(job.title),
                textAlign: TextAlign.center,
                style: context.text(
                  17,
                  weight: FontWeight.w700,
                  color: Sticky.ink,
                  height: 1.3,
                ),
              ),
              Text(
                context.tr(job.place),
                textAlign: TextAlign.center,
                style: context.text(
                  14,
                  color: const Color(0xFF4A433F),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                context.tr(job.sign),
                textAlign: TextAlign.center,
                style: context.hand(
                  25,
                  color: const Color(0xFFA82C07),
                  height: 1.05,
                ),
              ),
            ],
          ),
        ),
        const Positioned(
          top: -9,
          left: 0,
          right: 0,
          child: Center(child: Tape(width: 58, height: 18)),
        ),
        if (stamp > 0)
          PositionedDirectional(
            bottom: -9,
            end: -14,
            child: Stamp(
              context.tr(Ui.realJob),
              size: 19,
              color: Palette.light.accent,
              tilt: -0.16,
              gap: 2.7,
              landed: stamp,
            ),
          ),
      ],
    );
  }
}

// --------------------------------------------------------------- the website

/// JOBY as small as it gets: its name, and a row for each job that is live.
class _MiniSite extends StatelessWidget {
  const _MiniSite({required this.titles, required this.rows});

  final List<Tx> titles;

  /// One for each row, so that a job finds the one it goes to.
  final List<GlobalKey> rows;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Material(
      color: palette.card,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: palette.ink, width: 2.2),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 44,
            padding: const EdgeInsetsDirectional.only(start: 10, end: 14),
            decoration: BoxDecoration(
              color: const Color(0xFF096DCA),
              border: Border(
                bottom: BorderSide(color: palette.ink, width: 2.2),
              ),
            ),
            child: Row(
              spacing: 5,
              children: [
                Image.asset(
                  'assets/images/joby-logo.webp',
                  width: 88,
                  height: 40,
                  filterQuality: FilterQuality.medium,
                  semanticLabel: 'JOBY',
                ),
                const Spacer(),
                for (var i = 0; i < 2; i++)
                  const Icon(Icons.circle, size: 6, color: Colors.white),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              spacing: 8,
              children: [
                for (final (index, key) in rows.indexed)
                  SizedBox(
                    key: key,
                    height: 40,
                    width: double.infinity,
                    child: index < titles.length
                        ? _LiveJob(titles[index], isNew: index > 0)
                        : CustomPaint(painter: _EmptyRow(palette.line)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LiveJob extends StatelessWidget {
  const _LiveJob(this.title, {required this.isNew});

  final Tx title;
  final bool isNew;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final still = !isNew || MediaQuery.disableAnimationsOf(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.9, end: 1),
      duration: still ? Duration.zero : const Duration(milliseconds: 320),
      curve: Curves.easeOutBack,
      builder: (context, scale, child) =>
          Transform.scale(scale: scale, child: child),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          border: Border.all(color: palette.ink, width: 1.8),
          borderRadius: BorderRadius.circular(7),
        ),
        child: Row(
          spacing: 8,
          children: [
            Expanded(
              child: Text(
                context.tr(title),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.text(14.5, weight: FontWeight.w700),
              ),
            ),
            Icon(Icons.circle, size: 9, color: palette.ok),
          ],
        ),
      ),
    );
  }
}

/// A row that waits for a job.
class _EmptyRow extends CustomPainter {
  _EmptyRow(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final edge = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          (Offset.zero & size).deflate(0.75),
          const Radius.circular(7),
        ),
      );
    canvas.drawPath(
      dashed(edge, 4, 4),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
  }

  @override
  bool shouldRepaint(_EmptyRow old) => old.color != color;
}
