// Colonna di riquadri (campi, card, pulsanti) con lo spazio standard tra
// due vicini: lo mette solo questo componente, sempre uguale (giro 11, C2).
// Con l'interruttore acceso toglie gli spazi messi a mano e usa [gap]
// (solo sotto un riquadro che occupa posto, AmaterasuGapAfter);
// spento è la Column di prima, identica.

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class AmaterasuBlockStack extends StatelessWidget {
  const AmaterasuBlockStack({
    super.key,
    required this.children,
    this.crossAxisAlignment = CrossAxisAlignment.stretch,
    this.mainAxisSize = MainAxisSize.min,
  });

  /// The one space between two blocks next to each other.
  static const gap = AmaterasuSpacing.cardGap;

  final List<Widget> children;
  final CrossAxisAlignment crossAxisAlignment;
  final MainAxisSize mainAxisSize;

  /// True for an empty SizedBox used only as a space (or a hidden block).
  static bool isSpacer(Widget w) => w is SizedBox && w.child == null;

  @override
  Widget build(BuildContext context) {
    if (!amaterasuEditorCentraleEnabled) {
      return Column(
        crossAxisAlignment: crossAxisAlignment,
        mainAxisSize: mainAxisSize,
        children: children,
      );
    }
    final shown = [
      for (final c in children)
        if (!isSpacer(c)) c,
    ];
    return Column(
      crossAxisAlignment: crossAxisAlignment,
      mainAxisSize: mainAxisSize,
      children: [
        for (final (i, c) in shown.indexed)
          i < shown.length - 1 ? AmaterasuGapAfter(child: c) : c,
      ],
    );
  }
}

/// Puts [AmaterasuBlockStack.gap] under [child] only when it takes room:
/// a block that shows nothing (e.g. an empty group) adds no space.
class AmaterasuGapAfter extends SingleChildRenderObjectWidget {
  const AmaterasuGapAfter({super.key, super.child});

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderGapAfter();
}

class _RenderGapAfter extends RenderProxyBox {
  static double _plus(double h) => h > 0 ? h + AmaterasuBlockStack.gap : 0;

  @override
  double computeMinIntrinsicHeight(double width) =>
      _plus(super.computeMinIntrinsicHeight(width));

  @override
  double computeMaxIntrinsicHeight(double width) =>
      _plus(super.computeMaxIntrinsicHeight(width));

  @override
  Size computeDryLayout(covariant BoxConstraints constraints) {
    final box = child;
    if (box == null) return constraints.smallest;
    final s = box.getDryLayout(constraints.copyWith(minHeight: 0));
    return constraints.constrain(Size(s.width, _plus(s.height)));
  }

  @override
  void performLayout() {
    final box = child;
    if (box == null) {
      size = constraints.smallest;
      return;
    }
    box.layout(constraints.copyWith(minHeight: 0), parentUsesSize: true);
    final h = box.size.height;
    size = constraints.constrain(Size(box.size.width, _plus(h)));
  }
}
