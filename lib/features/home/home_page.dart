import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/settings.dart';
import '../../content/portfolio_content.dart';
import '../../theme/app_theme.dart';
import '../../widgets/buttons.dart';
import '../../widgets/layout.dart';
import '../../widgets/paper.dart';
import '../cases/cases_section.dart';
import '../collab/collab_section.dart';
import '../cv/cv_dialog.dart';
import '../hero/hero_section.dart';
import '../sections/sections.dart';
import '../work/project_search.dart';
import '../work/work_section.dart';
import 'header.dart';
import 'side_tabs.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.settings});

  final AppSettings settings;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scroll = ScrollController();
  final _search = TextEditingController();
  final _searchFocus = FocusNode();
  final _current = ValueNotifier<Section?>(null);
  final _keys = {for (final section in Section.values) section: GlobalKey()};
  final _viewport = GlobalKey();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_trackSection);
    HardwareKeyboard.instance.addHandler(_onKey);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_onKey);
    _scroll.dispose();
    _search.dispose();
    _searchFocus.dispose();
    _current.dispose();
    super.dispose();
  }

  /// "/" jumps to the search field.
  bool _onKey(KeyEvent event) {
    if (event is! KeyDownEvent ||
        event.character != '/' ||
        _searchFocus.hasFocus ||
        ModalRoute.of(context)?.isCurrent == false) {
      return false;
    }
    _searchFocus.requestFocus();
    return true;
  }

  /// Highlights the last section whose top has passed the upper part of the
  /// screen.
  void _trackSection() {
    final viewport = _viewport.currentContext?.findRenderObject() as RenderBox?;
    if (viewport == null) return;
    final line =
        viewport.localToGlobal(Offset.zero).dy + viewport.size.height * 0.4;
    Section? current;
    for (final section in Section.values) {
      final box = _keys[section]!.currentContext?.findRenderObject();
      if (box is RenderBox && box.localToGlobal(Offset.zero).dy <= line) {
        current = section;
      }
    }
    _current.value = current;
  }

  Duration get _scrollDuration => MediaQuery.disableAnimationsOf(context)
      ? Duration.zero
      : const Duration(milliseconds: 500);

  void _goTo(Section section) {
    final target = _keys[section]!.currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(
      target,
      duration: _scrollDuration,
      curve: Curves.easeInOut,
    );
  }

  /// Shows what the search found. JOBY is not one of the filtered projects, so
  /// a search for it or its tools leads to the collab.
  void _goToMatch() {
    final query = _search.text;
    final language = context.language;
    final inWork = projects.any((p) => projectMatches(p, query, language));
    _goTo(
      !inWork && collabMatches(query, language) ? Section.collab : Section.work,
    );
  }

  void _goHome() {
    if (_scrollDuration == Duration.zero) {
      _scroll.jumpTo(0);
    } else {
      _scroll.animateTo(0, duration: _scrollDuration, curve: Curves.easeInOut);
    }
  }

  Future<void> _copyEmail() async {
    final messenger = ScaffoldMessenger.of(context);
    var message = context.tr(Ui.copied);
    try {
      await Clipboard.setData(const ClipboardData(text: Links.email));
    } on PlatformException {
      message = Links.email;
    }
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final compact = isCompact(context);
    final gap = compact ? 56.0 : 72.0;

    Widget section(Widget child, {Section? anchor}) => Padding(
      key: anchor == null ? null : _keys[anchor],
      padding: EdgeInsets.only(top: gap),
      child: PageWidth(child: child),
    );

    return Scaffold(
      body: Column(
        children: [
          SiteHeader(
            current: _current,
            searchController: _search,
            searchFocus: _searchFocus,
            onSearchSubmitted: _goToMatch,
            onSection: _goTo,
            onHome: _goHome,
            onCv: () => showCv(context),
            onToggleTheme: () =>
                widget.settings.toggleTheme(Theme.of(context).brightness),
            onToggleLanguage: widget.settings.toggleLanguage,
          ),
          Expanded(
            key: _viewport,
            child: Stack(
              children: [
                SingleChildScrollView(
                  controller: _scroll,
                  child: RuledPaper(
                    child: Padding(
                      padding: EdgeInsets.only(bottom: gap),
                      // Only the sections that filter rebuild while typing.
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          section(
                            HeroSection(
                              onSeeWork: () => _goTo(Section.work),
                              onCv: () => showCv(context),
                            ),
                          ),
                          section(const NowSection()),
                          section(
                            _Searched(
                              controller: _search,
                              builder: (query) => WorkSection(query: query),
                            ),
                            anchor: Section.work,
                          ),
                          section(
                            const CollabSection(),
                            anchor: Section.collab,
                          ),
                          section(const PrinciplesSection()),
                          section(
                            _Searched(
                              controller: _search,
                              builder: (query) => CasesSection(query: query),
                            ),
                            anchor: Section.cases,
                          ),
                          section(
                            _Searched(
                              controller: _search,
                              builder: (query) =>
                                  ExperienceSection(query: query),
                            ),
                            anchor: Section.experience,
                          ),
                          section(
                            const OpenSourceSection(),
                            anchor: Section.openSource,
                          ),
                          section(
                            _Searched(
                              controller: _search,
                              builder: (query) => SkillsSection(query: query),
                            ),
                            anchor: Section.skills,
                          ),
                          section(const AboutSection(), anchor: Section.about),
                          section(
                            ContactSection(onCopy: _copyEmail),
                            anchor: Section.contact,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                if (!compact)
                  PositionedDirectional(
                    end: 0,
                    top: 0,
                    bottom: 0,
                    child: Center(
                      child: SideTabs(
                        tabs: [
                          (context.tr(Ui.myCv), () => showCv(context)),
                          ('GitHub', () => openLink(context, Links.github)),
                          (context.tr(Ui.hireMe), () => _goTo(Section.contact)),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Searched extends StatelessWidget {
  const _Searched({required this.controller, required this.builder});

  final TextEditingController controller;
  final Widget Function(String query) builder;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: controller,
      builder: (context, value, _) => builder(value.text),
    );
  }
}
