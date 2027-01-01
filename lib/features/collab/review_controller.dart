import 'package:flutter/foundation.dart';

import '../../content/models.dart';
import '../../content/portfolio_content.dart';

/// Where a job goes after a decision.
enum Outcome {
  /// On the website.
  live,

  /// Into the bin, for good.
  binned,

  /// Into the bin and back on the pile, because it was real.
  rescued,
}

/// State of the review toy: a visitor goes through the jobs of the morning. A
/// job that is not real never goes live, whatever they decide.
class ReviewController extends ChangeNotifier {
  int _at = 0;
  List<Tx> _online = const [firstOnline];
  (Tx, {bool good})? _reply = _start;

  static const _start = (Ui.firstJob, good: false);

  /// The job on top of the pile, or null once all of them are decided.
  JobNote? get job => _at < jobNotes.length ? jobNotes[_at] : null;

  /// Counted from 1.
  int get number => _at + 1;

  /// The jobs under this one.
  int get waiting => job == null ? 0 : jobNotes.length - _at - 1;

  /// The titles on the website.
  List<Tx> get online => _online;

  /// What I say about the last decision, and whether I agree with it.
  (Tx, {bool good})? get reply => _reply;

  /// Answers the visitor. The job stays on the pile until [settle].
  Outcome decide({required bool publish}) {
    final note = job!;
    final outcome = switch (publish) {
      _ when !note.real => Outcome.binned,
      true => Outcome.live,
      false => Outcome.rescued,
    };
    _reply = outcome == Outcome.live
        // Said once it is there.
        ? null
        : (publish ? note.onPublish : note.onThrow, good: publish == note.real);
    notifyListeners();
    return outcome;
  }

  /// The job has arrived where [outcome] sent it.
  void settle(Outcome outcome) {
    if (outcome == Outcome.live) {
      _online = [..._online, job!.title];
      _reply = (job!.onPublish, good: true);
    }
    if (outcome != Outcome.rescued) _at++;
    if (job == null) _reply = (Ui.allReal, good: true);
    notifyListeners();
  }

  void restart() {
    _at = 0;
    _online = const [firstOnline];
    _reply = _start;
    notifyListeners();
  }
}
