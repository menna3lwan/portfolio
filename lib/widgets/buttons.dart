import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/app_theme.dart';

/// Opens a link in a new tab, and a letter in the visitor's mail program; tells
/// the visitor if the browser refuses.
Future<void> openLink(BuildContext context, String url) async {
  final messenger = ScaffoldMessenger.maybeOf(context);
  final uri = Uri.base.resolve(url);
  final opened = await launchUrl(
    uri,
    webOnlyWindowName: uri.isScheme('mailto') ? '_self' : '_blank',
  );
  if (!opened) {
    messenger?.showSnackBar(SnackBar(content: Text(url)));
  }
}

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.outlined = false,
    this.height = 44,
  });

  final String label;
  final VoidCallback onPressed;
  final bool outlined;
  final double height;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: outlined ? palette.card : palette.accent,
        foregroundColor: outlined ? palette.accent : palette.onAccent,
        minimumSize: Size(64, height),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: outlined
              ? BorderSide(color: palette.accent, width: 1.5)
              : BorderSide.none,
        ),
        textStyle: context.text(16, weight: FontWeight.w700),
      ),
      child: Text(label),
    );
  }
}

/// Underlined text link.
class LinkText extends StatelessWidget {
  const LinkText({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 4),
        minimumSize: const Size(0, 32),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        alignment: AlignmentDirectional.centerStart,
      ),
      child: Text(
        label,
        style: context
            .text(16, weight: FontWeight.w700, color: context.palette.accent)
            .copyWith(
              decoration: TextDecoration.underline,
              decorationColor: context.palette.accent,
            ),
      ),
    );
  }
}

/// Rounded toggle used by the header and the project filters.
class AppChip extends StatelessWidget {
  const AppChip({
    super.key,
    required this.onPressed,
    required this.child,
    this.selected = false,
    this.height = 36,
    this.width,
    this.semanticLabel,
  });

  final VoidCallback onPressed;
  final Widget child;
  final bool selected;
  final double height;
  final double? width;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final color = selected ? palette.onAccent : palette.ink;
    return Semantics(
      selected: selected,
      label: semanticLabel,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: selected ? palette.accent : palette.card,
          foregroundColor: color,
          minimumSize: Size(width ?? 0, height),
          fixedSize: width == null ? null : Size(width!, height),
          padding: EdgeInsets.symmetric(horizontal: width == null ? 16 : 0),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: StadiumBorder(
            side: BorderSide(
              color: selected ? palette.accent : palette.line,
              width: 1.5,
            ),
          ),
          textStyle: context.text(14, weight: FontWeight.w700),
        ),
        child: child,
      ),
    );
  }
}

/// Small handwritten technology tag.
class Tag extends StatelessWidget {
  const Tag(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: context.palette.well,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: context.hand(19, color: context.palette.body, latin: true),
      ),
    );
  }
}
