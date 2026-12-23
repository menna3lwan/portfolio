import 'package:material_ui/material_ui.dart';

import '../../content/models.dart';
import '../../content/portfolio_content.dart';
import '../../theme/app_theme.dart';
import '../../widgets/buttons.dart';
import '../../widgets/hand.dart';
import '../../widgets/layout.dart';
import '../../widgets/paper.dart';
import '../work/project_search.dart';

class NowSection extends StatelessWidget {
  const NowSection({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ArrowNote(context.tr(Ui.nowNote)),
        const SizedBox(height: 14),
        Columns(
          columns: width >= Breakpoints.split ? 3 : 1,
          children: [
            for (final role in currentRoles)
              PaperCard(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 12,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          context.tr(role.organisation),
                          style: context.text(14, color: palette.muted),
                        ),
                        Text(
                          context.tr(role.since),
                          style: context.hand(21, color: palette.ok),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      context.tr(role.title),
                      style: context.text(19, weight: FontWeight.w700),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      context.tr(role.description),
                      style: context.text(15, color: palette.body),
                    ),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: 40),
        Text(context.tr(Ui.workedAt), style: context.hand(28)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 28,
          runSpacing: 6,
          children: [
            for (final name in organisations)
              Text(
                name,
                style: context.text(
                  20,
                  weight: FontWeight.w700,
                  color: palette.body,
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class PrinciplesSection extends StatelessWidget {
  const PrinciplesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHead(kicker: Ui.rulesKicker, title: Ui.howTitle),
        const SizedBox(height: 28),
        Columns(
          columns: width >= Breakpoints.split ? 3 : 1,
          gap: 28,
          children: [
            for (final (index, principle) in principles.indexed)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Transform.rotate(
                    angle: index.isEven ? -0.1 : 0.07,
                    child: Container(
                      width: 42,
                      height: 42,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        border: Border.all(color: palette.accent, width: 2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${index + 1}',
                        style: context.hand(28, height: 1),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        style: context.text(16, color: palette.body),
                        children: [
                          TextSpan(
                            text: '${context.tr(principle.title)} ',
                            style: context.text(16, weight: FontWeight.w700),
                          ),
                          TextSpan(text: context.tr(principle.body)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ],
    );
  }
}

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key, required this.query});

  final String query;

  @override
  Widget build(BuildContext context) {
    final visible = [
      for (final item in journey)
        if (experienceMatches(item, query, context.language)) item,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHead(
          kicker: Ui.xpKicker,
          title: Ui.xpTitle,
          subtitle: Ui.xpSub,
        ),
        const SizedBox(height: 28),
        if (visible.isNotEmpty)
          PaperCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (final (index, item) in visible.indexed) ...[
                  if (index > 0)
                    Divider(
                      height: 1.5,
                      thickness: 1.5,
                      color: context.palette.border,
                    ),
                  _ExperienceRow(key: ValueKey(item), item: item),
                ],
              ],
            ),
          ),
      ],
    );
  }
}

class _ExperienceRow extends StatefulWidget {
  const _ExperienceRow({super.key, required this.item});

  final Experience item;

  @override
  State<_ExperienceRow> createState() => _ExperienceRowState();
}

class _ExperienceRowState extends State<_ExperienceRow> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final palette = context.palette;
    final wide = MediaQuery.sizeOf(context).width >= Breakpoints.split;
    final period = Text(
      context.tr(item.period),
      style: context.text(14, color: palette.muted),
    );
    final title = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!wide) period,
        Text(
          context.tr(item.role),
          style: context.text(16, weight: FontWeight.w700),
        ),
        Text(
          context.tr(item.organisation),
          style: context.text(15, color: palette.body),
        ),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          expanded: _open,
          button: true,
          child: InkWell(
            onTap: () => setState(() => _open = !_open),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
              child: Row(
                children: [
                  if (wide) SizedBox(width: 186, child: period),
                  Expanded(child: title),
                  const SizedBox(width: 12),
                  ExcludeSemantics(
                    child: AnimatedRotation(
                      turns: _open ? 0.125 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: Text('+', style: context.hand(34, height: 1)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (_open)
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(wide ? 208 : 22, 0, 22, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 6,
              children: [
                for (final point in item.points)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('•  ', style: context.text(16, color: palette.body)),
                      Expanded(
                        child: Text(
                          context.tr(point),
                          style: context.text(16, color: palette.body),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class OpenSourceSection extends StatelessWidget {
  const OpenSourceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHead(
          kicker: Ui.ossKicker,
          title: Ui.openSource,
          subtitle: Ui.ossSub,
        ),
        const SizedBox(height: 28),
        Columns(
          columns: width >= Breakpoints.split ? 3 : 1,
          gap: 20,
          children: [
            for (final (index, pr) in pullRequests.indexed)
              Transform.rotate(
                angle: index == 1 ? 0.018 : -0.014,
                child: PaperCard(
                  padding: const EdgeInsets.all(24),
                  radius: 4,
                  borderColor: palette.ink,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        pr.repository,
                        textDirection: TextDirection.ltr,
                        style: context.text(19, weight: FontWeight.w700),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        context.tr(pr.summary),
                        style: context.text(16, color: palette.body),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'pull request #${pr.number}',
                        textDirection: TextDirection.ltr,
                        style: context.hand(24),
                      ),
                      LinkText(
                        label: context.tr(Ui.viewOnGitHub),
                        onPressed: () => openLink(context, pr.url),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key, required this.query});

  final String query;

  static const _icons = {
    SkillIcon.architecture: Icons.layers_outlined,
    SkillIcon.data: Icons.storage_outlined,
    SkillIcon.quality: Icons.verified_outlined,
    SkillIcon.tooling: Icons.build_outlined,
    SkillIcon.ai: Icons.auto_awesome_outlined,
    SkillIcon.databases: Icons.table_chart_outlined,
    SkillIcon.languages: Icons.code,
    SkillIcon.foundations: Icons.account_tree_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHead(kicker: Ui.skillsKicker, title: Ui.skills),
        const SizedBox(height: 28),
        Columns(
          columns: width >= Breakpoints.split ? 4 : (width >= 520 ? 2 : 1),
          children: [
            for (final group in skillGroups)
              if (skillMatches(group, query, context.language))
                PaperCard(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(_icons[group.icon], color: palette.accent),
                      const SizedBox(height: 12),
                      Text(
                        context.tr(group.name),
                        style: context.text(18, weight: FontWeight.w700),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        context.tr(group.items),
                        style: context.text(15, color: palette.body),
                      ),
                    ],
                  ),
                ),
          ],
        ),
      ],
    );
  }
}

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final split = MediaQuery.sizeOf(context).width >= Breakpoints.split;
    final why = Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(
          child: PaperCard(
            radius: 4,
            borderColor: palette.ink,
            padding: EdgeInsets.zero,
            child: const SizedBox.expand(),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(32),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  context.tr(aboutTitle),
                  style: context.text(28, weight: FontWeight.w700, height: 1.3),
                ),
                for (final paragraph in aboutParagraphs) ...[
                  const SizedBox(height: 10),
                  Text(
                    context.tr(paragraph),
                    style: context.text(16, color: palette.body),
                  ),
                ],
              ],
            ),
          ),
        ),
        const PositionedDirectional(top: -12, start: 28, child: Tape()),
      ],
    );
    final list = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16,
      children: [
        for (final credential in credentials)
          PaperCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Tag(context.tr(credential.label)),
                const SizedBox(height: 8),
                Text(
                  context.tr(credential.title),
                  style: context.text(19, weight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(
                  context.tr(credential.detail),
                  style: context.text(15, color: palette.muted),
                ),
              ],
            ),
          ),
      ],
    );
    if (!split) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 24,
        children: [why, list],
      );
    }
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 24,
        children: [
          Expanded(child: why),
          Expanded(child: list),
        ],
      ),
    );
  }
}

class ContactSection extends StatelessWidget {
  const ContactSection({super.key, required this.onCopy});

  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final email = Text(
      Links.email,
      textDirection: TextDirection.ltr,
      style: context.text(18, weight: FontWeight.w700),
    );
    final copy = AppButton(
      key: const Key('copyEmail'),
      label: context.tr(Ui.copy),
      onPressed: onCopy,
    );
    return Column(
      children: [
        const SectionHead(
          kicker: Ui.sayHello,
          title: Ui.contactTitle,
          subtitle: Ui.contactSub,
          center: true,
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 6, 6, 6),
          decoration: BoxDecoration(
            color: palette.card,
            border: Border.all(color: palette.line, width: 1.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 8,
            children: [email, copy],
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.center,
          children: [
            AppButton(
              label: 'LinkedIn',
              outlined: true,
              onPressed: () => openLink(context, Links.linkedIn),
            ),
            AppButton(
              label: 'GitHub',
              outlined: true,
              onPressed: () => openLink(context, Links.github),
            ),
          ],
        ),
      ],
    );
  }
}
