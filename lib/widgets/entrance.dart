import 'package:flutter/widgets.dart';

/// Runs once from 0 to 1, as soon as the page can be seen: the splash keeps
/// everything below it waiting. Visitors who ask for less motion start at 1.
class Entrance extends StatefulWidget {
  const Entrance({
    super.key,
    required this.builder,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 700),
    this.curve = Curves.easeInOutCubic,
  });

  final Widget Function(BuildContext context, double progress) builder;
  final Duration delay;
  final Duration duration;
  final Curve curve;

  @override
  State<Entrance> createState() => _EntranceState();
}

class _EntranceState extends State<Entrance>
    with SingleTickerProviderStateMixin {
  late final _clock = AnimationController(
    vsync: this,
    duration: widget.delay + widget.duration,
  );
  late final _progress = _clock.drive(
    CurveTween(
      curve: Interval(
        widget.delay.inMicroseconds / _clock.duration!.inMicroseconds,
        1,
        curve: widget.curve,
      ),
    ),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _clock.value = 1;
    } else if (TickerMode.valuesOf(context).enabled && _clock.isDismissed) {
      _clock.forward();
    }
  }

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _progress,
    builder: (context, _) => widget.builder(context, _progress.value),
  );
}
