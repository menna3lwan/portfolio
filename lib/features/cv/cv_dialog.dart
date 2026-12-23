import 'package:material_ui/material_ui.dart';

import '../../content/portfolio_content.dart';
import '../../theme/app_theme.dart';
import '../../widgets/buttons.dart';
import '../../widgets/layout.dart';

Future<void> showCv(BuildContext context) =>
    showDialog<void>(context: context, builder: (_) => const CvDialog());

/// The CV page, with a zoom for small screens and a link to the PDF itself.
class CvDialog extends StatefulWidget {
  const CvDialog({super.key});

  @override
  State<CvDialog> createState() => _CvDialogState();
}

class _CvDialogState extends State<CvDialog> {
  bool _zoomed = false;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final factor = !_zoomed ? 1.0 : (isCompact(context) ? 3.0 : 1.8);
    return Dialog(
      insetPadding: const EdgeInsets.all(16),
      backgroundColor: palette.frame,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: palette.line, width: 1.5),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  Text(
                    context.tr(Ui.cvTitle),
                    style: context.text(16, weight: FontWeight.w700),
                  ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      AppChip(
                        selected: _zoomed,
                        onPressed: () => setState(() => _zoomed = !_zoomed),
                        child: Text(
                          context.tr(_zoomed ? Ui.fitWidth : Ui.zoomIn),
                        ),
                      ),
                      AppChip(
                        onPressed: () => openLink(context, Links.cvPdf),
                        child: Text(context.tr(Ui.downloadPdf)),
                      ),
                      AppButton(
                        key: const Key('closeCv'),
                        label: context.tr(Ui.close),
                        height: 36,
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Flexible(
              child: ColoredBox(
                color: Colors.white,
                child: LayoutBuilder(
                  builder: (context, constraints) => SingleChildScrollView(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Image.asset(
                        'assets/images/cv.png',
                        width: constraints.maxWidth * factor,
                        fit: BoxFit.fitWidth,
                        filterQuality: FilterQuality.medium,
                        semanticLabel: context.tr(Ui.cvTitle),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
