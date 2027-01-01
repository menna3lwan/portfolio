import 'package:material_ui/material_ui.dart';

import '../../content/models.dart';
import '../../content/portfolio_content.dart';
import '../../theme/app_theme.dart';
import '../../widgets/buttons.dart';
import '../../widgets/layout.dart';

/// Page sections reachable from the header.
enum Section {
  work(Ui.work),
  collab(Ui.collab),
  cases(Ui.cases),
  experience(Ui.experience),
  openSource(Ui.openSource),
  skills(Ui.skills),
  about(Ui.about),
  contact(Ui.getInTouch);

  const Section(this.label);
  final Tx label;

  /// Contact has its own button rather than a nav link.
  static const inNav = [
    work,
    collab,
    cases,
    experience,
    openSource,
    skills,
    about,
  ];
}

class SiteHeader extends StatefulWidget {
  const SiteHeader({
    super.key,
    required this.current,
    required this.searchController,
    required this.searchFocus,
    required this.onSearchSubmitted,
    required this.onSection,
    required this.onHome,
    required this.onCv,
    required this.onToggleTheme,
    required this.onToggleLanguage,
  });

  final ValueNotifier<Section?> current;
  final TextEditingController searchController;
  final FocusNode searchFocus;
  final VoidCallback onSearchSubmitted;
  final ValueChanged<Section> onSection;
  final VoidCallback onHome;
  final VoidCallback onCv;
  final VoidCallback onToggleTheme;
  final VoidCallback onToggleLanguage;

  @override
  State<SiteHeader> createState() => _SiteHeaderState();
}

class _SiteHeaderState extends State<SiteHeader> {
  bool _menuOpen = false;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final width = MediaQuery.sizeOf(context).width;
    final wide = width >= Breakpoints.wide;
    final compact = width < Breakpoints.compact;
    final dark = Theme.of(context).brightness == Brightness.dark;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: palette.frame,
        border: Border(bottom: BorderSide(color: palette.line, width: 1.5)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: compact ? 12 : pageGutter(width),
              vertical: 15,
            ),
            child: Row(
              spacing: compact ? 8 : 16,
              children: [
                if (width >= 360) _Logo(dark: dark, onTap: widget.onHome),
                Expanded(
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: wide ? 260 : 520),
                      child: _search(context),
                    ),
                  ),
                ),
                if (wide)
                  ValueListenableBuilder(
                    valueListenable: widget.current,
                    builder: (context, current, _) => Row(
                      children: [
                        for (final section in Section.inNav)
                          _NavLink(
                            section: section,
                            active: section == current,
                            onTap: () => widget.onSection(section),
                          ),
                      ],
                    ),
                  ),
                AppChip(
                  key: const Key('theme'),
                  height: 40,
                  width: 40,
                  selected: dark,
                  semanticLabel: context.tr(Ui.darkMode),
                  onPressed: widget.onToggleTheme,
                  child: const Icon(Icons.contrast, size: 20),
                ),
                AppChip(
                  key: const Key('language'),
                  height: 40,
                  onPressed: widget.onToggleLanguage,
                  child: Text(context.isArabic ? 'English' : 'عربي'),
                ),
                if (!compact)
                  AppButton(
                    label: context.tr(Ui.getInTouch),
                    height: 40,
                    onPressed: () => widget.onSection(Section.contact),
                  ),
                if (!wide)
                  IconButton(
                    key: const Key('menu'),
                    tooltip: context.tr(Ui.menu),
                    onPressed: () => setState(() => _menuOpen = !_menuOpen),
                    icon: Icon(_menuOpen ? Icons.close : Icons.menu),
                  ),
              ],
            ),
          ),
          if (_menuOpen && !wide) _menu(context),
        ],
      ),
    );
  }

  Widget _search(BuildContext context) {
    final palette = context.palette;
    OutlineInputBorder border(Color color) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: color, width: 1.5),
    );
    return SizedBox(
      height: 40,
      child: TextField(
        key: const Key('search'),
        controller: widget.searchController,
        focusNode: widget.searchFocus,
        onSubmitted: (_) => widget.onSearchSubmitted(),
        style: context.text(15),
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          hintText: context.tr(Ui.search),
          hintStyle: context.text(15, color: palette.muted),
          prefixIcon: Icon(Icons.search, size: 20, color: palette.muted),
          prefixIconConstraints: const BoxConstraints(minWidth: 38),
          filled: true,
          fillColor: palette.card,
          isDense: true,
          // Fills the 40 pixels around a line of text.
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 8,
          ),
          enabledBorder: border(palette.border),
          focusedBorder: border(palette.accent),
        ),
      ),
    );
  }

  Widget _menu(BuildContext context) {
    void close(VoidCallback action) {
      setState(() => _menuOpen = false);
      action();
    }

    Widget item(String label, VoidCallback action) => TextButton(
      onPressed: () => close(action),
      style: TextButton.styleFrom(
        alignment: AlignmentDirectional.centerStart,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: const RoundedRectangleBorder(),
      ),
      child: Text(label, style: context.text(16, weight: FontWeight.w700)),
    );

    return ColoredBox(
      color: context.palette.card,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height - 90,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final section in Section.values)
                item(
                  context.tr(section.label),
                  () => widget.onSection(section),
                ),
              item(context.tr(Ui.myCv), widget.onCv),
            ],
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo({required this.dark, required this.onTap});

  final bool dark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final showName = MediaQuery.sizeOf(context).width >= 620;
    return Semantics(
      button: true,
      label: 'Menna Elwan',
      child: InkWell(
        onTap: onTap,
        child: ExcludeSemantics(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            // The wordmark is Latin in both languages.
            textDirection: TextDirection.ltr,
            children: [
              Image.asset(
                'assets/images/${dark ? 'logo_dark' : 'logo'}.webp',
                // Its place is kept while it loads.
                width: 28,
                height: 30,
                filterQuality: FilterQuality.medium,
              ),
              if (showName) ...[
                const SizedBox(width: 6),
                Text.rich(
                  TextSpan(
                    style: context
                        .text(23, weight: FontWeight.w800, spacing: -0.5)
                        .copyWith(fontFamily: 'Atkinson'),
                    children: [
                      const TextSpan(text: 'Menna'),
                      TextSpan(
                        text: 'Elwan',
                        style: TextStyle(color: context.palette.accent),
                      ),
                    ],
                  ),
                  textDirection: TextDirection.ltr,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({
    required this.section,
    required this.active,
    required this.onTap,
  });

  final Section section;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        minimumSize: const Size(0, 40),
        padding: const EdgeInsets.symmetric(horizontal: 9),
      ),
      child: Text(
        context.tr(section.label),
        style: context.text(
          15,
          weight: FontWeight.w700,
          color: active ? context.palette.accent : context.palette.ink,
        ),
      ),
    );
  }
}
