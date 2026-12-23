import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Breakpoints shared by every section, in logical pixels.
abstract final class Breakpoints {
  /// Below this the side tabs disappear and margins tighten.
  static const compact = 760.0;

  /// From this width the hero, cards and about section use two columns.
  static const split = 860.0;

  /// From this width the header shows the section links.
  static const wide = 1180.0;

  static const content = 1040.0;
}

bool isCompact(BuildContext context) =>
    MediaQuery.sizeOf(context).width < Breakpoints.compact;

/// The centred page column.
class PageWidth extends StatelessWidget {
  const PageWidth({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final EdgeInsetsGeometry margin;
    if (width < Breakpoints.compact) {
      // Leaves room for the notebook margin line on the start side.
      margin = const EdgeInsetsDirectional.only(start: 32, end: 16);
    } else {
      final gutter = width < Breakpoints.wide ? 56.0 : 24.0;
      margin = EdgeInsets.symmetric(
        horizontal: math.max(gutter, (width - Breakpoints.content) / 2),
      );
    }
    return Padding(padding: margin, child: child);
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
