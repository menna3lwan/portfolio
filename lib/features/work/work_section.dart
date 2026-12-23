import 'package:material_ui/material_ui.dart';

import '../../content/models.dart';
import '../../content/portfolio_content.dart';
import '../../theme/app_theme.dart';
import '../../widgets/buttons.dart';
import '../../widgets/copy.dart';
import '../../widgets/hand.dart';
import '../../widgets/layout.dart';
import '../../widgets/on_screen.dart';
import '../../widgets/paper.dart';
import '../../widgets/sketch.dart';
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
    final cards = [
      // Global keys keep an opened card open when the filter moves it to the
      // other column.
      for (final project in visible)
        ProjectCard(key: GlobalObjectKey(project), project: project),
    ];
    final roomy = MediaQuery.sizeOf(context).width >= Breakpoints.roomy;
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
          )
        else if (roomy && cards.length > 1)
          TwoColumns(children: cards)
        else
          Column(spacing: 20, children: cards),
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
    final project = widget.project;
    return PaperCard(
      padding: EdgeInsets.all(isCompact(context) ? 18 : 24),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final photo = _Photo(project);
          final part = [
            const SizedBox(height: 16),
            _part(context),
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Semantics(
                expanded: _open,
                child: LinkText(
                  label: context.tr(_open ? Ui.close : Ui.readIt),
                  onPressed: () => setState(() => _open = !_open),
                ),
              ),
            ),
          ];
          // A card as wide as the page has room for the text next to pictures.
          final beside = width >= 800;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (width >= 480)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 24,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [_story(context), if (beside) ...part],
                      ),
                    ),
                    SizedBox(
                      width: (width * 0.42).clamp(210, 300),
                      child: photo,
                    ),
                  ],
                )
              else ...[
                _story(context),
                const SizedBox(height: 16),
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 300),
                    child: photo,
                  ),
                ),
              ],
              if (!beside) ...part,
              if (_open) ..._more(context, beside: beside),
            ],
          );
        },
      ),
    );
  }

  Widget _story(BuildContext context) {
    final project = widget.project;
    final palette = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr(project.meta),
          style: context.text(14, color: palette.muted),
        ),
        const SizedBox(height: 4),
        Text(
          context.tr(project.title),
          style: context.text(22, weight: FontWeight.w700, height: 1.35),
        ),
        const SizedBox(height: 8),
        Text(
          context.tr(project.description),
          style: context.text(16, color: palette.body),
        ),
      ],
    );
  }

  Widget _part(BuildContext context) {
    final palette = context.palette;
    return Container(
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
          Text(context.tr(widget.project.myPart), style: context.text(15)),
        ],
      ),
    );
  }

  /// The challenge, with its drawing [beside] it or below it.
  List<Widget> _more(BuildContext context, {required bool beside}) {
    final project = widget.project;
    final sketch = project.scene == null ? null : Sketch(project.scene!);
    final challenge = [
      Text(
        context.tr(Ui.challenge),
        style: context.text(14, weight: FontWeight.w700),
      ),
      Copy(
        project.challenge,
        style: context.text(15, color: context.palette.body),
      ),
    ];
    final details = [
      const SizedBox(height: 14),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [for (final item in project.stack) Tag(item)],
      ),
      if (project.links.isNotEmpty) ...[
        const SizedBox(height: 8),
        Wrap(
          spacing: 24,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            for (final (label, url) in project.links)
              LinkText(
                label: context.tr(label),
                onPressed: () => openLink(context, url),
              ),
            if (project.note case final note?)
              HandText(context.tr(note), size: 24, tilt: -0.02),
          ],
        ),
      ],
    ];
    return [
      Divider(color: context.palette.line, height: 24),
      if (beside && sketch != null)
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 24,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [...challenge, ...details],
              ),
            ),
            SizedBox(width: 460, child: sketch),
          ],
        )
      else ...[
        ...challenge,
        if (sketch != null) ...[const SizedBox(height: 14), sketch],
        ...details,
      ],
    ];
  }
}

/// The app in a taped print. It moves while it is on the screen, and is not
/// downloaded before it is close to it.
class _Photo extends StatefulWidget {
  const _Photo(this.project);

  final Project project;

  @override
  State<_Photo> createState() => _PhotoState();
}

class _PhotoState extends State<_Photo> {
  bool _near = false;
  bool _wanted = false;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    return OnScreen(
      ahead: 600,
      onChanged: (near) => setState(() {
        _near = near;
        _wanted |= near;
      }),
      child: AspectRatio(
        aspectRatio: 560 / 540,
        child: _wanted
            ? TickerMode(
                enabled: _near,
                child: Image.asset(
                  'assets/images/work-${widget.project.image}'
                  '${still ? '' : '-moving'}.webp',
                  filterQuality: FilterQuality.medium,
                  gaplessPlayback: true,
                  semanticLabel: context.tr(widget.project.title),
                ),
              )
            : null,
      ),
    );
  }
}
