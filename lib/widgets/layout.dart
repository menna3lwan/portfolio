import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Breakpoints shared by every section, in logical pixels.
abstract final class Breakpoints {
  /// Below this the side tabs disappear and margins tighten.
  static const compact = 760.0;

  /// From this width the hero, cards and about section use two columns.
  static const split = 860.0;

  /// From this width the header shows the section links, and the question wall
  /// keeps its answer beside it.
  static const wide = 1260.0;

  /// From this width the work and the journey run in two columns.
  static const roomy = 1400.0;

  /// The page column stops growing here.
  static const content = 1640.0;
}

bool isCompact(BuildContext context) =>
    MediaQuery.sizeOf(context).width < Breakpoints.compact;

/// The space beside the page column in a window that is not compact: a small
/// share of it, with room for the side tabs at least.
double pageGutter(double width) =>
    math.max(math.max(64, width * 0.06), (width - Breakpoints.content) / 2);

/// The centred page column.
class PageWidth extends StatelessWidget {
  const PageWidth({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Padding(
      padding: width < Breakpoints.compact
          // Leaves room for the notebook margin line on the start side.
          ? const EdgeInsetsDirectional.only(start: 32, end: 16)
          : EdgeInsets.symmetric(horizontal: pageGutter(width)),
      child: child,
    );
  }
}

/// Deals [children] into two columns that grow on their own, so that opening
/// one card moves only what is below it.
class TwoColumns extends StatelessWidget {
  const TwoColumns({super.key, required this.children, this.gap = 24});

  final List<Widget> children;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: gap,
      children: [
        for (var column = 0; column < 2; column++)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: gap,
              children: [
                for (var i = column; i < children.length; i += 2) children[i],
              ],
            ),
          ),
      ],
    );
  }
}

/// Lays [children] out in rows of [columns] with equal heights per row.
class Columns extends StatelessWidget {
  const Columns({
    super.key,
    required this.columns,
    required this.children,
    this.gap = 16,
  });

  final int columns;
  final List<Widget> children;
  final double gap;

  @override
  Widget build(BuildContext context) {
    if (columns == 1) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: gap,
        children: children,
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: gap,
      children: [
        for (var row = 0; row < children.length; row += columns)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: gap,
              children: [
                for (var i = row; i < row + columns; i++)
                  Expanded(
                    child: i < children.length
                        ? children[i]
                        : const SizedBox.shrink(),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
