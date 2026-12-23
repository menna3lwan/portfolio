import 'package:material_ui/material_ui.dart';

import '../../theme/app_theme.dart';

/// The sticky tabs on the edge of the screen.
class SideTabs extends StatelessWidget {
  const SideTabs({super.key, required this.tabs});

  final List<(String, VoidCallback)> tabs;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 10,
      children: [
        for (final (index, (label, onTap)) in tabs.indexed)
          Material(
            color: context.palette.tabs[index].$1,
            elevation: 2,
            borderRadius: const BorderRadiusDirectional.horizontal(
              start: Radius.circular(6),
            ),
            child: InkWell(
              onTap: onTap,
              child: SizedBox(
                width: 44,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: RotatedBox(
                    quarterTurns: rtl ? 1 : 3,
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      style: context.hand(
                        24,
                        color: context.palette.tabs[index].$2,
                        height: 1,
                        latin: !hasArabic(label),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
