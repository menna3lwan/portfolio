import 'dart:async';

import 'package:flutter/foundation.dart';

class DemoInvoice {
  DemoInvoice(this.number, {required this.synced});

  final int number;
  bool synced;
}

/// State of the offline-mode toy: invoices created offline wait in a queue and
/// are sent one by one, in order, once the connection is back.
class OfflineDemoController extends ChangeNotifier {
  OfflineDemoController();

  static const syncStep = Duration(milliseconds: 350);

  final List<DemoInvoice> _invoices = [
    for (final number in [20416, 20417, 20418])
      DemoInvoice(number, synced: true),
  ];
  Timer? _timer;
  bool _online = true;

  bool get online => _online;
  List<DemoInvoice> get invoices => List.unmodifiable(_invoices);

  void add() {
    _invoices.add(DemoInvoice(_invoices.last.number + 1, synced: false));
    if (_online) _scheduleSync();
    notifyListeners();
  }

  void toggleConnection() {
    _online = !_online;
    if (_online) {
      _scheduleSync();
    } else {
      _timer?.cancel();
      _timer = null;
    }
    notifyListeners();
  }

  void _scheduleSync() {
    if (_timer != null || _invoices.every((invoice) => invoice.synced)) return;
    _timer = Timer(syncStep, () {
      _timer = null;
      _invoices.firstWhere((invoice) => !invoice.synced).synced = true;
      _scheduleSync();
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
