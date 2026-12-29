// Giro 20 (punto 33): una fila di pulsanti in fondo a un modulo. Se c'è
// posto stanno su una riga e si dividono lo spazio; se non c'è, vanno a
// capo i pulsanti interi: il testo di un pulsante non si spezza mai.

import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:flutter/material.dart';

class AmaterasuActionRow extends StatelessWidget {
  const AmaterasuActionRow({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      // Room for each button: under this, the labels would break.
      final each = box.maxWidth / children.length;
      if (each >= _minWidth) {
        return Row(
          children: [
            for (final (i, child) in children.indexed) ...[
              if (i > 0) const SizedBox(width: AmaterasuSpacing.sm),
              Expanded(child: child),
            ],
          ],
        );
      }
      return Wrap(
        alignment: WrapAlignment.end,
        spacing: AmaterasuSpacing.sm,
        runSpacing: AmaterasuSpacing.sm,
        children: children,
      );
    },
  );

  static const double _minWidth = 132;
}
