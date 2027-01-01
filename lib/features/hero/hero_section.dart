import 'package:material_ui/material_ui.dart';

import '../../content/portfolio_content.dart';
import '../../theme/app_theme.dart';
import '../../widgets/buttons.dart';
import '../../widgets/copy.dart';
import '../../widgets/entrance.dart';
import '../../widgets/hand.dart';
import '../../widgets/layout.dart';
import '../../widgets/paper.dart';
import '../../widgets/stamp.dart';
import 'headline.dart';
import 'offline_demo.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.onSeeWork, required this.onCv});

  final VoidCallback onSeeWork;
  final VoidCallback onCv;

  @override
  Widget build(BuildContext context) {
    final split = MediaQuery.sizeOf(context).width >= Breakpoints.split;
    final intro = _Intro(onSeeWork: onSeeWork, onCv: onCv);
    final side = Column(
      children: [
        const _Portrait(),
        const SizedBox(height: 20),
        ArrowNote(context.tr(Ui.pullPlug), center: true),
        const SizedBox(height: 12),
        const OfflineDemo(),
      ],
    );
    if (split) {
      return Row(
        children: [
          Expanded(child: intro),
          const SizedBox(width: 64),
          SizedBox(width: 340, child: side),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        intro,
        const SizedBox(height: 40),
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: side,
          ),
        ),
      ],
    );
  }
}

class _Intro extends StatelessWidget {
  const _Intro({required this.onSeeWork, required this.onCv});

  final VoidCallback onSeeWork;
  final VoidCallback onCv;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HandText(context.tr(Ui.kicker)),
        const SizedBox(height: 12),
        const Headline(),
        const SizedBox(height: 24),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Copy(
            summary,
            style: context.text(18, color: palette.body, height: 1.85),
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            AppButton(label: context.tr(Ui.seeWork), onPressed: onSeeWork),
            AppButton(
              key: const Key('readCv'),
              label: context.tr(Ui.readCv),
              outlined: true,
              onPressed: onCv,
            ),
          ],
        ),
        const SizedBox(height: 36),
        Divider(color: palette.line, height: 1),
        const SizedBox(height: 20),
        Columns(
          columns: width < 600 ? 2 : 4,
          children: [
            for (final stat in stats)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    stat.value,
                    textDirection: TextDirection.ltr,
                    style: context.hand(48, height: 1),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    context.tr(stat.label),
                    style: context.text(14, color: palette.muted, height: 1.35),
                  ),
                ],
              ),
          ],
        ),
      ],
    );
  }
}

class _Portrait extends StatelessWidget {
  const _Portrait();

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Transform.rotate(
          angle: 0.035,
          child: PhotoPrint(
            photo: const AspectRatio(
              aspectRatio: 1,
              child: Image(
                image: AssetImage('assets/images/portrait.webp'),
                fit: BoxFit.cover,
                alignment: Alignment(0, -0.6),
                semanticLabel: 'Menna Elwan at her graduation',
              ),
            ),
            caption: context.tr(Ui.classOf),
          ),
        ),
        const PositionedDirectional(top: -10, start: 28, child: Tape()),
        PositionedDirectional(
          bottom: 34,
          start: -14,
          child: Entrance(
            delay: const Duration(milliseconds: 1000),
            duration: const Duration(milliseconds: 380),
            curve: Curves.easeInCubic,
            builder: (context, landed) =>
                Stamp(context.tr(Ui.edition), landed: landed),
          ),
        ),
      ],
    );
  }
}
