import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../content/cases.dart';
import '../../content/portfolio_content.dart';
import '../../theme/app_theme.dart';
import '../../theme/palette.dart';
import '../../widgets/buttons.dart';
import '../../widgets/hand.dart';
import '../../widgets/layout.dart';
import '../../widgets/on_screen.dart';
import '../../widgets/paper.dart';
import '../work/project_search.dart';
import 'case_answer.dart';
import 'case_note.dart';

/// "What happens when…": a wall of questions and how I would answer them.
class CasesSection extends StatefulWidget {
  const CasesSection({super.key, required this.query});

  final String query;

  @override
  State<CasesSection> createState() => _CasesSectionState();
}

class _CasesSectionState extends State<CasesSection> {
  /// The questions that are open, the latest one last. Next to the wall there
  /// is room for one answer, and the first question is open until another is.
  final _open = <int>[];

  void _show(int index) => setState(() {
    _open
      ..remove(index)
      ..add(index);
  });

  /// Closes [index], or opens it in place of the others in its [row], so that
  /// nothing above it moves.
  void _toggle(int index, Iterable<int> row) => setState(() {
    final close = _open.contains(index);
    _open.removeWhere(row.contains);
    if (!close) _open.add(index);
  });

  bool _faded(BuildContext context, int index) =>
      !caseMatches(cases[index], widget.query, context.language);

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= Breakpoints.wide;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHead(
          kicker: Ui.casesKicker,
          title: Ui.casesTitle,
          subtitle: Ui.casesSub,
        ),
        const SizedBox(height: 24),
        _Turns(builder: wide ? _besideTheWall : _underTheNotes),
      ],
    );
  }

  Widget _besideTheWall(BuildContext context, ValueListenable<int?> turn) {
    final open = _open.lastOrNull ?? 0;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 40,
      children: [
        Expanded(
          flex: 48,
          child: _Wall(
            note: (index, color) => CaseNote(
              index: index,
              color: color,
              open: index == open,
              faded: _faded(context, index),
              turn: turn,
              onTap: () => _show(index),
              cursor: SystemMouseCursors.grab,
            ),
          ),
        ),
        Expanded(
          flex: 52,
          child: PaperCard(
            padding: const EdgeInsets.all(24),
            // As tall as the longest answer, so the page stays where it is.
            child: IndexedStack(
              index: open,
              children: [
                for (final (index, item) in cases.indexed)
                  CaseAnswer(item, active: index == open),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _underTheNotes(BuildContext context, ValueListenable<int?> turn) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width >= 900
            ? 6
            : width >= 560
            ? 4
            : width >= 420
            ? 3
            : 2;
        final gap = columns == 2 ? 12.0 : 16.0;
        final scale =
            (width - gap * (columns - 1)) / columns / CaseNote.size.width;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var first = 0; first < cases.length; first += columns)
              _row(
                context,
                [
                  for (
                    var i = first;
                    i < math.min(first + columns, cases.length);
                    i++
                  )
                    i,
                ],
                columns: columns,
                note: CaseNote.size * scale,
                gap: gap,
                turn: turn,
              ),
          ],
        );
      },
    );
  }

  /// Notes next to each other, and the answer of the open one below them.
  Widget _row(
    BuildContext context,
    List<int> row, {
    required int columns,
    required Size note,
    required double gap,
    required ValueListenable<int?> turn,
  }) {
    final open = _open.where(row.contains).lastOrNull;
    final answer = Padding(
      padding: EdgeInsets.only(top: open == null ? 0 : 8, bottom: gap),
      child: open == null
          ? const SizedBox(width: double.infinity)
          : PaperCard(
              key: ValueKey(open),
              padding: EdgeInsets.all(isCompact(context) ? 16 : 24),
              child: CaseAnswer(cases[open]),
            ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          spacing: gap,
          children: [
            for (final index in row)
              SizedBox.fromSize(
                size: note,
                child: CaseNote(
                  index: index,
                  color: _color(index, columns),
                  open: index == open,
                  faded: _faded(context, index),
                  turn: turn,
                  onTap: () => _toggle(index, row),
                ),
              ),
          ],
        ),
        if (MediaQuery.disableAnimationsOf(context))
          answer
        else
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: answer,
          ),
      ],
    );
  }
}

/// No two neighbors on the wall have the same color.
Color _color(int index, int columns) =>
    (index ~/ columns + index % columns).isEven ? Sticky.yellow : Sticky.peach;

/// Lets the notes move their doodles in turn while they are on the screen.
class _Turns extends StatefulWidget {
  const _Turns({required this.builder});

  final Widget Function(BuildContext context, ValueListenable<int?> turn)
  builder;

  @override
  State<_Turns> createState() => _TurnsState();
}

class _TurnsState extends State<_Turns> {
  final _turn = ValueNotifier<int?>(null);
  Timer? _timer;
  int _turns = 0;
  bool _visible = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _startOrStop();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _turn.dispose();
    super.dispose();
  }

  void _startOrStop() {
    _timer?.cancel();
    if (!_visible || MediaQuery.disableAnimationsOf(context)) return;
    _timer = Timer.periodic(const Duration(milliseconds: 1400), (_) {
      // Jumps around the wall, and still gets to every note.
      _turn.value = _turns++ * 5 % cases.length;
    });
  }

  @override
  Widget build(BuildContext context) => OnScreen(
    onChanged: (visible) {
      _visible = visible;
      _startOrStop();
    },
    child: widget.builder(context, _turn),
  );
}

/// Notes that a mouse or a pen can drag around. Touch is left alone, so that
/// swiping keeps scrolling the page.
class _Wall extends StatefulWidget {
  const _Wall({required this.note});

  final Widget Function(int index, Color color) note;

  @override
  State<_Wall> createState() => _WallState();
}

class _WallState extends State<_Wall> {
  static const _gap = 14.0;

  final _moved = <int, Offset>{};

  /// Paint order; the last note touched is on top.
  final _order = List<int>.generate(cases.length, (i) => i);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: HandText(context.tr(Ui.casesHint), size: 26)),
            const SizedBox(width: 12),
            AppChip(
              key: const Key('tidy'),
              onPressed: () => setState(_moved.clear),
              child: Text(context.tr(Ui.tidy)),
            ),
          ],
        ),
        const SizedBox(height: 14),
        LayoutBuilder(builder: _notes),
      ],
    );
  }

  Widget _notes(BuildContext context, BoxConstraints constraints) {
    final width = constraints.maxWidth;
    final columns = width >= 620 ? 4 : 3;
    final rows = (cases.length / columns).ceil();
    final note = Size(
      (width - _gap * (columns - 1)) / columns,
      (width - _gap * (columns - 1)) /
          columns *
          CaseNote.size.height /
          CaseNote.size.width,
    );
    final height = rows * note.height + (rows - 1) * _gap;
    final rtl = Directionality.of(context) == TextDirection.rtl;

    Offset home(int index) {
      final column = index % columns;
      return Offset(
        (rtl ? columns - 1 - column : column) * (note.width + _gap),
        (index ~/ columns) * (note.height + _gap),
      );
    }

    Offset clamp(Offset position) => Offset(
      position.dx.clamp(0, width - note.width),
      position.dy.clamp(0, height - note.height),
    );

    return SizedBox(
      height: height,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          for (final index in _order)
            Positioned.fromRect(
              key: ValueKey(index),
              rect: clamp(home(index) + (_moved[index] ?? Offset.zero)) & note,
              child: GestureDetector(
                supportedDevices: const {
                  PointerDeviceKind.mouse,
                  PointerDeviceKind.stylus,
                  PointerDeviceKind.trackpad,
                },
                onPanStart: (_) => setState(() {
                  _order
                    ..remove(index)
                    ..add(index);
                }),
                onPanUpdate: (details) => setState(() {
                  final at = home(index) + (_moved[index] ?? Offset.zero);
                  _moved[index] = clamp(at + details.delta) - home(index);
                }),
                child: widget.note(index, _color(index, columns)),
              ),
            ),
        ],
      ),
    );
  }
}
