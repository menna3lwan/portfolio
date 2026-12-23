import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

import '../content/models.dart';
import '../theme/app_theme.dart';
import 'buttons.dart';

final _link = RegExp(r'\[([^\]]+)\]\(([^)]+)\)');

/// [text] without the addresses of its links.
String withoutLinks(String text) =>
    text.replaceAllMapped(_link, (link) => link[1]!);

/// A paragraph with `[words](address)` links in it.
class Copy extends StatefulWidget {
  const Copy(this.text, {super.key, required this.style, this.before});

  final Tx text;
  final TextStyle style;

  /// Something small in front of the first word.
  final Widget? before;

  @override
  State<Copy> createState() => _CopyState();
}

class _CopyState extends State<Copy> {
  final _taps = <TapGestureRecognizer>[];
  List<InlineSpan> _spans = const [];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The theme or the language changed.
    _read();
  }

  @override
  void didUpdateWidget(Copy oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.text != oldWidget.text) _read();
  }

  @override
  void dispose() {
    _forget();
    super.dispose();
  }

  void _forget() {
    for (final tap in _taps) {
      tap.dispose();
    }
    _taps.clear();
  }

  void _read() {
    _forget();
    final text = context.tr(widget.text);
    final accent = context.palette.accent;
    final spans = <InlineSpan>[];
    var at = 0;
    for (final link in _link.allMatches(text)) {
      final address = link[2]!;
      final tap = TapGestureRecognizer()
        ..onTap = () => openLink(context, address);
      _taps.add(tap);
      spans
        ..add(TextSpan(text: text.substring(at, link.start)))
        ..add(
          TextSpan(
            text: link[1],
            recognizer: tap,
            style: TextStyle(
              color: accent,
              decoration: TextDecoration.underline,
              decorationColor: accent,
            ),
          ),
        );
      at = link.end;
    }
    _spans = spans..add(TextSpan(text: text.substring(at)));
  }

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        style: widget.style,
        children: [
          if (widget.before case final before?)
            WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: before,
              ),
            ),
          ..._spans,
        ],
      ),
    );
  }
}
