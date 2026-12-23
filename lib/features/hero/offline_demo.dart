import 'package:material_ui/material_ui.dart';

import '../../content/portfolio_content.dart';
import '../../theme/app_theme.dart';
import '../../widgets/buttons.dart';
import '../../widgets/paper.dart';
import 'offline_demo_controller.dart';

class OfflineDemo extends StatefulWidget {
  const OfflineDemo({super.key});

  @override
  State<OfflineDemo> createState() => _OfflineDemoState();
}

class _OfflineDemoState extends State<OfflineDemo> {
  final _controller = OfflineDemoController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return PaperCard(
      padding: const EdgeInsets.all(18),
      child: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          final online = _controller.online;
          final all = _controller.invoices;
          final latest = all.sublist(all.length - 3);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      context.tr(Ui.tryOffline),
                      style: context.text(16, weight: FontWeight.w700),
                    ),
                  ),
                  AppChip(
                    key: const Key('connection'),
                    onPressed: _controller.toggleConnection,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.circle,
                          size: 10,
                          color: online ? palette.ok : palette.warn,
                        ),
                        const SizedBox(width: 8),
                        Text(context.tr(online ? Ui.online : Ui.offline)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Semantics(
                liveRegion: true,
                child: Column(
                  children: [
                    for (final invoice in latest) _Row(invoice: invoice),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              AppButton(
                label: context.tr(Ui.newInvoice),
                outlined: true,
                height: 40,
                onPressed: _controller.add,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.invoice});

  final DemoInvoice invoice;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      height: 38,
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: palette.border)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              '${context.tr(Ui.invoice)} INV-${invoice.number}',
              style: context.text(14),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: invoice.synced ? palette.okSoft : palette.warnSoft,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              context.tr(invoice.synced ? Ui.synced : Ui.queued),
              style: context.text(
                13,
                weight: FontWeight.w700,
                color: invoice.synced ? palette.ok : palette.warn,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
