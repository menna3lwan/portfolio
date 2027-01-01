import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../content/models.dart';
import '../../content/portfolio_content.dart';
import '../../theme/app_theme.dart';
import '../../theme/palette.dart';
import '../../widgets/buttons.dart';
import '../../widgets/hand.dart';
import '../../widgets/layout.dart';
import '../../widgets/paper.dart';
import '../../widgets/sketch.dart';
import 'joby_print.dart';
import 'review_desk.dart';

/// JOBY, the job website I made with Ismail Magdy.
class CollabSection extends StatelessWidget {
  const CollabSection({super.key});

  @override
  Widget build(BuildContext context) {
    // Read as a whole, and not line by line with the card beside it.
    Widget below(String note, Widget card, {required bool fill}) => Semantics(
      container: true,
      explicitChildNodes: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // On one line on a phone too.
          ArrowNote(note, size: isCompact(context) ? 26 : 30),
          const SizedBox(height: 14),
          if (fill) Expanded(child: card) else card,
        ],
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHead(
          kicker: Ui.collabKicker,
          title: Ui.collab,
          subtitle: Ui.collabSub,
        ),
        const SizedBox(height: 28),
        const _Joby(),
        const SizedBox(height: 36),
        LayoutBuilder(
          builder: (context, constraints) {
            final beside = constraints.maxWidth >= 1020;
            final desk = below(
              context.tr(Ui.deskNote),
              ReviewDesk(fill: beside),
              fill: beside,
            );
            final parts = below(
              context.tr(Ui.partsNote),
              _Parts(fill: beside),
              fill: beside,
            );
            if (!beside) return Column(spacing: 36, children: [desk, parts]);
            return IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 24,
                children: [
                  Expanded(flex: 28, child: desk),
                  Expanded(flex: 25, child: parts),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

/// What it is, what it looks like and who made which part.
class _Joby extends StatelessWidget {
  const _Joby();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = 44.0;
        final beside = constraints.maxWidth >= 870;
        final padding = beside ? 36.0 : (isCompact(context) ? 18.0 : 24.0);
        final width = constraints.maxWidth - 2 * padding;
        return PaperCard(
          padding: EdgeInsets.all(padding),
          child: beside
              ? IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: gap,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _story(context, size: 28),
                            const SizedBox(height: 22),
                            _links(context),
                            const SizedBox(height: 28),
                            const Spacer(),
                            _who(context, beside: true),
                          ],
                        ),
                      ),
                      Center(
                        child: SizedBox(
                          width: math.min((width - gap) / 2, 640),
                          child: const JobyPrint(),
                        ),
                      ),
                    ],
                  ),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _story(context, size: 24),
                    const SizedBox(height: 30),
                    Center(
                      child: SizedBox(
                        width: math.min(width - 4, 620),
                        child: const JobyPrint(),
                      ),
                    ),
                    const SizedBox(height: 26),
                    _links(context),
                    const SizedBox(height: 26),
                    _who(context, beside: width >= 470),
                  ],
                ),
        );
      },
    );
  }

  Widget _story(BuildContext context, {required double size}) {
    final palette = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 7,
              children: [
                Icon(Icons.circle, size: 9, color: palette.ok),
                Text(
                  context.tr(Ui.jobyLive),
                  style: context.text(
                    14,
                    weight: FontWeight.w700,
                    color: palette.ok,
                  ),
                ),
              ],
            ),
            Text(
              context.tr(Ui.jobyMeta),
              style: context.text(14, color: palette.muted),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          context.tr(Ui.jobyTitle),
          style: context.text(
            size,
            weight: FontWeight.w700,
            height: context.isArabic ? 1.45 : 1.3,
            spacing: -0.3,
          ),
        ),
        const SizedBox(height: 10),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 690),
          child: Text(
            context.tr(Ui.jobyStory),
            style: context.text(17, color: palette.body, height: 1.7),
          ),
        ),
      ],
    );
  }

  Widget _links(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        AppButton(
          label: context.tr(Ui.openJoby),
          onPressed: () => openLink(context, context.tr(Links.joby)),
        ),
        AppButton(
          label: context.tr(Ui.jobyCode),
          outlined: true,
          onPressed: () => openLink(context, Links.jobyCode),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: LinkText(
            label: context.tr(Ui.jobyPost),
            onPressed: () => openLink(context, Links.jobyPost),
          ),
        ),
      ],
    );
  }

  Widget _who(BuildContext context, {required bool beside}) {
    final menna = _Slip(
      name: context.tr(Ui.menna),
      part: context.tr(Ui.mennaPart),
      color: Sticky.peach,
      degrees: -1.1,
    );
    final ismail = _Slip(
      name: context.tr(Ui.ismail),
      part: context.tr(Ui.ismailPart),
      color: Sticky.yellow,
      degrees: 1,
      // On a phone the cross holds it.
      taped: beside,
      onTap: () => openLink(context, Links.ismail),
    );
    final times = ExcludeSemantics(
      child: CustomPaint(
        size: const Size(46, 46),
        painter: _Times(context.palette.accent),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HandText(context.tr(Ui.whoDidWhat), size: 26, tilt: -0.026),
        const SizedBox(height: 16),
        if (beside)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 4,
              children: [
                Expanded(flex: 14, child: menna),
                Center(child: times),
                Expanded(flex: 11, child: ismail),
              ],
            ),
          )
        else
          Column(
            children: [
              menna,
              // Over the edges of both papers.
              SizedBox(
                height: 32,
                child: OverflowBox(maxHeight: 46, child: times),
              ),
              ismail,
            ],
          ),
      ],
    );
  }
}

/// A taped piece of paper with somebody's name on it.
class _Slip extends StatelessWidget {
  const _Slip({
    required this.name,
    required this.part,
    required this.color,
    required this.degrees,
    this.taped = true,
    this.onTap,
  });

  final String name;
  final String part;
  final Color color;
  final double degrees;
  final bool taped;

  /// Makes the name a link.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final title = Text(
      name,
      style: context.hand(31, color: Sticky.ink, height: 1.1),
    );
    return Tilted(
      degrees: degrees,
      builder: (context, _) => Stack(
        clipBehavior: Clip.none,
        fit: StackFit.passthrough,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(18, 20, 18, 16),
            decoration: BoxDecoration(
              color: color,
              boxShadow: const [
                BoxShadow(
                  color: Color(0x21000000),
                  blurRadius: 10,
                  offset: Offset(2, 5),
                ),
              ],
            ),
            child: Material(
              type: MaterialType.transparency,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (onTap == null)
                    title
                  else
                    Semantics(
                      link: true,
                      child: InkWell(
                        onTap: onTap,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            title,
                            Positioned(
                              left: 0,
                              right: 0,
                              // Arabic has marks below the letters.
                              bottom: context.isArabic ? -3 : 3,
                              height: 1.5,
                              child: const ColoredBox(color: Sticky.orange),
                            ),
                          ],
                        ),
                      ),
                    ),
                  const SizedBox(height: 4),
                  Text(
                    part,
                    style: context.text(15.5, color: Sticky.ink, height: 1.5),
                  ),
                ],
              ),
            ),
          ),
          if (taped)
            const Positioned(
              top: -10,
              left: 0,
              right: 0,
              child: Center(child: Tape(width: 62, height: 20)),
            ),
        ],
      ),
    );
  }
}

/// The cross between two names.
class _Times extends CustomPainter {
  _Times(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawPath(
      Path()
        ..moveTo(10, 9)
        ..cubicTo(17, 18, 28, 29, 37, 37)
        ..moveTo(36, 8)
        ..cubicTo(29, 18, 18, 28, 9, 38),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4.5
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_Times old) => old.color != color;
}

/// The parts that JOBY is made of.
class _Parts extends StatelessWidget {
  const _Parts({required this.fill});

  /// Whether the parts share all the height the card is given.
  final bool fill;

  @override
  Widget build(BuildContext context) {
    final list = Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        for (final (index, part) in jobyParts.indexed) ...[
          if (index > 0)
            Divider(height: 1.5, thickness: 1.5, color: context.palette.border),
          _Part(part),
        ],
      ],
    );
    return PaperCard(
      padding: EdgeInsets.all(isCompact(context) ? 18 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            context.tr(Ui.partsTitle),
            style: context.text(19, weight: FontWeight.w700, height: 1.35),
          ),
          const SizedBox(height: 8),
          if (fill) Expanded(child: list) else list,
        ],
      ),
    );
  }
}

/// Its doodle moves when the mouse comes by.
class _Part extends StatefulWidget {
  const _Part(this.part);

  final SystemPart part;

  @override
  State<_Part> createState() => _PartState();
}

class _PartState extends State<_Part> {
  int _moves = 0;

  @override
  Widget build(BuildContext context) {
    final part = widget.part;
    return MergeSemantics(
      child: MouseRegion(
        onEnter: (_) => setState(() => _moves++),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 3),
                child: SizedBox(
                  width: 48,
                  child: Doodle(part.doodle, turn: _moves),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 10,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          context.tr(part.name),
                          style: context.text(16, weight: FontWeight.w700),
                        ),
                        for (final tool in part.tools) Tag(tool),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      context.tr(part.description),
                      style: context.text(15, color: context.palette.body),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
