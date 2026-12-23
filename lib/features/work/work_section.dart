import 'package:material_ui/material_ui.dart';

import '../../content/models.dart';
import '../../content/portfolio_content.dart';
import '../../theme/app_theme.dart';
import '../../widgets/buttons.dart';
import '../../widgets/hand.dart';
import '../../widgets/layout.dart';
import '../../widgets/paper.dart';
import 'project_search.dart';

class WorkSection extends StatefulWidget {
  const WorkSection({super.key, required this.query});

  final String query;

  @override
  State<WorkSection> createState() => _WorkSectionState();
}

class _WorkSectionState extends State<WorkSection> {
  ProjectKind? _filter;

  @override
  Widget build(BuildContext context) {
    final visible = [
      for (final project in projects)
        if ((_filter == null || project.kinds.contains(_filter)) &&
            projectMatches(project, widget.query, context.language))
          project,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHead(
          kicker: Ui.workKicker,
          title: Ui.workTitle,
          subtitle: Ui.workSub,
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final filter in filters)
              AppChip(
                key: Key('filter-${filter.kind?.name ?? 'all'}'),
                selected: _filter == filter.kind,
                onPressed: () => setState(() => _filter = filter.kind),
                child: Text(context.tr(filter.label)),
              ),
          ],
        ),
        const SizedBox(height: 20),
        if (visible.isEmpty)
          Text(
            context.tr(Ui.noMatch),
            style: context.text(16, color: context.palette.muted),
          ),
        Column(
          spacing: 18,
          children: [
            // Keyed so an opened card stays with its project while filtering.
            for (final project in visible)
              ProjectCard(key: ValueKey(project.image), project: project),
          ],
        ),
      ],
    );
  }
}

class ProjectCard extends StatefulWidget {
  const ProjectCard({super.key, required this.project});

  final Project project;

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final split = MediaQuery.sizeOf(context).width >= Breakpoints.split;
    final preview = _Preview(project: widget.project);
    final body = _body(context);
    return PaperCard(
      padding: EdgeInsets.all(isCompact(context) ? 18 : 24),
      child: split
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: body),
                const SizedBox(width: 28),
                SizedBox(width: 300, height: 280, child: preview),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                body,
                const SizedBox(height: 20),
                SizedBox(height: 250, child: preview),
              ],
            ),
    );
  }

  Widget _body(BuildContext context) {
    final project = widget.project;
    final palette = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ExcludeSemantics(
              child: CircleAvatar(
                radius: 20,
                backgroundColor: palette.well,
                child: Text(
                  project.initial,
                  style: context.text(
                    16,
                    weight: FontWeight.w800,
                    color: palette.muted,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                context.tr(project.meta),
                style: context.text(14, color: palette.muted),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          context.tr(project.title),
          style: context.text(22, weight: FontWeight.w700, height: 1.35),
        ),
        const SizedBox(height: 6),
        Text(
          context.tr(project.description),
          style: context.text(16, color: palette.body),
        ),
        const SizedBox(height: 14),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
          decoration: BoxDecoration(
            color: palette.frame,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(Ui.myPart),
                style: context.hand(24, color: palette.ok),
              ),
              Text(context.tr(project.myPart), style: context.text(15)),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Semantics(
          expanded: _open,
          child: LinkText(
            label: context.tr(_open ? Ui.close : Ui.readIt),
            onPressed: () => setState(() => _open = !_open),
          ),
        ),
        if (_open) ...[
          Divider(color: palette.line, height: 24),
          Text(
            context.tr(Ui.challenge),
            style: context.text(14, weight: FontWeight.w700),
          ),
          Text(
            context.tr(project.challenge),
            style: context.text(15, color: palette.body),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (final item in project.stack) Tag(item)],
          ),
          if (project.repository case final url?) ...[
            const SizedBox(height: 8),
            LinkText(
              label: context.tr(Ui.viewCode),
              onPressed: () => openLink(context, url),
            ),
          ],
        ],
      ],
    );
  }
}

class _Preview extends StatelessWidget {
  const _Preview({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [context.palette.shotStart, context.palette.shotEnd],
        ),
      ),
      child: Image.asset(
        'assets/images/${project.image}.webp',
        fit: BoxFit.contain,
        filterQuality: FilterQuality.medium,
        semanticLabel: context.tr(project.title),
      ),
    );
  }
}
