import 'package:material_ui/material_ui.dart';

import '../../content/models.dart';
import '../../content/portfolio_content.dart';
import '../../theme/app_theme.dart';
import '../../theme/palette.dart';
import '../../widgets/copy.dart';
import '../../widgets/sketch.dart';

/// How I would answer one question: a drawing of it, the tempting fix, the one
/// I would pick and what that costs.
class CaseAnswer extends StatefulWidget {
  const CaseAnswer(this.item, {super.key, this.active = true});

  final Case item;

  /// An answer that is not on show keeps its drawing at the start.
  final bool active;

  @override
  State<CaseAnswer> createState() => _CaseAnswerState();
}

class _CaseAnswerState extends State<CaseAnswer> {
  /// The answer the visitor tried last, where there is a choice.
  Answer? _tried;
  int _scene = 0;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final answer = item.answers.length == 1 ? item.answers.single : _tried;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 14,
      children: [
        Wrap(
          spacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Semantics(
              header: true,
              child: Text(
                context.tr(item.name),
                style: context.text(22, weight: FontWeight.w700, height: 1.35),
              ),
            ),
            Text(
              context.tr(item.question).replaceAll('\n', ' '),
              style: context.hand(25),
            ),
          ],
        ),
        if (item.situation case final situation?)
          Text(
            context.tr(situation),
            style: context.text(16, color: context.palette.body),
          ),
        if (item.answers.length > 1)
          Wrap(
            spacing: 12,
            runSpacing: 10,
            children: [
              for (final (index, choice) in item.answers.indexed)
                PaperButton(
                  label: context.tr(choice.button!),
                  tilt: index.isEven ? -0.017 : 0.012,
                  pressed: choice == answer,
                  onPressed: () => setState(() => _tried = choice),
                ),
            ],
          ),
        _answer(context, answer),
      ],
    );
  }

  Widget _answer(BuildContext context, Answer? answer) {
    final scene = answer?.scenes[_scene];
    final drawing = [
      if (scene == null)
        _placeholder()
      else
        Sketch(scene, active: widget.active),
      if (scene?.next case final next?)
        PaperButton(
          label: context.tr(next),
          tilt: _scene.isEven ? -0.017 : 0.012,
          onPressed: () =>
              setState(() => _scene = (_scene + 1) % answer!.scenes.length),
        ),
    ];
    final lines = [
      for (final (aspect, text) in answer?.lines ?? const <(Aspect?, Tx)>[])
        Copy(
          text,
          style: context.text(16, color: context.palette.body),
          before: aspect == null ? null : _Label(aspect),
        ),
    ];
    Widget column(List<Widget> children) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 14,
      children: children,
    );
    return LayoutBuilder(
      builder: (context, constraints) => constraints.maxWidth < 800
          ? column([...drawing, ...lines])
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 24,
              children: [
                Expanded(child: column(drawing)),
                Expanded(child: column(lines)),
              ],
            ),
    );
  }

  /// Keeps the place of the drawing until the visitor chooses.
  Widget _placeholder() => SketchPaper(
    child: AspectRatio(
      aspectRatio: 560 / 210,
      child: Center(
        child: FractionallySizedBox(
          heightFactor: 0.6,
          child: Doodle(widget.item.doodle, turn: widget.active ? 1 : 0),
        ),
      ),
    ),
  );
}

/// The little paper that says what a line is about.
class _Label extends StatelessWidget {
  const _Label(this.aspect);

  final Aspect aspect;

  @override
  Widget build(BuildContext context) {
    final (text, color, ink, tilt) = switch (aspect) {
      Aspect.tempting => (Ui.tempting, Sticky.peach, Sticky.ink, -0.026),
      Aspect.pick => (Ui.pick, Sticky.orange, Colors.white, 0.017),
      Aspect.price => (Ui.price, Sticky.yellow, Sticky.ink, -0.017),
    };
    return Transform.rotate(
      angle: tilt,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9),
        decoration: BoxDecoration(color: color, boxShadow: _shadow),
        child: Text(
          context.tr(text),
          style: context.hand(20, color: ink, height: 1.1),
        ),
      ),
    );
  }
}

/// A strip of paper to press.
class PaperButton extends StatelessWidget {
  const PaperButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.tilt = 0,
    this.pressed = false,
  });

  final String label;
  final VoidCallback onPressed;
  final double tilt;

  /// It was the last one of its row that was chosen.
  final bool pressed;

  @override
  Widget build(BuildContext context) {
    final ink = pressed ? Sticky.ink : Colors.white;
    return Transform.rotate(
      angle: tilt,
      child: DecoratedBox(
        decoration: BoxDecoration(boxShadow: pressed ? null : _shadow),
        child: Semantics(
          selected: pressed,
          child: TextButton.icon(
            onPressed: onPressed,
            style: TextButton.styleFrom(
              backgroundColor: pressed ? Sticky.peach : Sticky.orange,
              foregroundColor: ink,
              minimumSize: const Size(0, 44),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              shape: const RoundedRectangleBorder(),
            ),
            iconAlignment: IconAlignment.end,
            icon: Icon(Icons.touch_app_outlined, size: 22, color: ink),
            label: Text(label, style: context.hand(26, color: ink, height: 1)),
          ),
        ),
      ),
    );
  }
}

const _shadow = [
  BoxShadow(color: Color(0x29000000), blurRadius: 3, offset: Offset(2, 3)),
];
