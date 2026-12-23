import 'package:flutter/widgets.dart';

/// Reports when [child] scrolls into the window and out of it, so that nothing
/// moves or loads out of sight.
class OnScreen extends StatefulWidget {
  const OnScreen({
    super.key,
    required this.onChanged,
    required this.child,
    this.ahead = 0,
  });

  final ValueChanged<bool> onChanged;
  final Widget child;

  /// Counts as in the window this many pixels before it is.
  final double ahead;

  @override
  State<OnScreen> createState() => _OnScreenState();
}

class _OnScreenState extends State<OnScreen> {
  ScrollPosition? _position;
  bool _visible = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final position = Scrollable.maybeOf(context)?.position;
    if (position != _position) {
      _position?.removeListener(_check);
      _position = position?..addListener(_check);
    }
    // Asks for the window size, so a new one gets here too.
    MediaQuery.sizeOf(context);
    _checkAfterLayout();
  }

  @override
  void didUpdateWidget(OnScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    _checkAfterLayout();
  }

  @override
  void dispose() {
    _position?.removeListener(_check);
    super.dispose();
  }

  void _checkAfterLayout() =>
      WidgetsBinding.instance.addPostFrameCallback((_) => _check());

  void _check() {
    if (!mounted) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    final visible =
        top + box.size.height > -widget.ahead &&
        top < MediaQuery.sizeOf(context).height + widget.ahead;
    if (visible == _visible) return;
    _visible = visible;
    widget.onChanged(visible);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
