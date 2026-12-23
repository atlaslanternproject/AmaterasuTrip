// Griglia delle azioni di una scheda (giro 11, B3): pulsanti larghi uguali,
// 2 colonne sul telefono e 3 quando c'è spazio. Se i pulsanti non
// riempiono le righe, il primo (l'azione principale) si allarga: così
// l'ultimo (Elimina) non resta mai da solo su una riga.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class AmaterasuActionGrid extends StatelessWidget {
  const AmaterasuActionGrid({
    super.key,
    required this.buttons,
    this.minHeight = 44,
  });

  final List<Widget> buttons;
  final double minHeight;

  /// From this width on, three columns.
  static const threeColumnsFrom = 520.0;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      const gap = AmaterasuSpacing.sm;
      final n = buttons.length;
      if (n == 0) return const SizedBox.shrink();
      if (!box.maxWidth.isFinite) {
        return Wrap(spacing: gap, runSpacing: gap, children: buttons);
      }
      final cols = box.maxWidth < threeColumnsFrom ? 2 : 3;
      final cell = (box.maxWidth - gap * (cols - 1)) / cols;
      final rest = n % cols;
      final firstSpan = rest == 0 ? 1 : cols - rest + 1;
      Widget sized(Widget b, int span) => SizedBox(
        width: cell * span + gap * (span - 1),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: minHeight),
          child: b,
        ),
      );
      final rows = <List<Widget>>[];
      var used = cols;
      for (var i = 0; i < n; i++) {
        final span = i == 0 ? firstSpan : 1;
        if (used + span > cols) {
          rows.add([]);
          used = 0;
        }
        rows.last.add(sized(buttons[i], span));
        used += span;
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: gap,
        children: [
          for (final row in rows)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: gap,
                children: row,
              ),
            ),
        ],
      );
    },
  );
}
