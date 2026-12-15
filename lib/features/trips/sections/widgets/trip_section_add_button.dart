// Pulsante "Aggiungi" delle sezioni (passo 5h del 15/12/2026). Oggi: "+"
// pieno arancio nell'intestazione. Con amaterasuAdaptiveAddButtonEnabled:
// "+" rotondo in basso a destra sul telefono, pulsante con la parola
// nell'intestazione su tablet e computer. Stessa chiave per i test.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';

/// Whether the "+" of [context] is the round button at the bottom.
bool tripSectionAddIsFloating(
  BuildContext context, {
  bool adaptive = amaterasuAdaptiveAddButtonEnabled,
}) =>
    adaptive &&
    AmaterasuLayout.formatOf(MediaQuery.sizeOf(context).width) ==
        AmaterasuFormat.phone;

/// The add button of the header (null when it floats at the bottom).
Widget? tripSectionHeaderAdd(
  BuildContext context, {
  required String keyPrefix,
  required String label,
  required VoidCallback onAdd,
  bool adaptive = amaterasuAdaptiveAddButtonEnabled,
}) {
  if (tripSectionAddIsFloating(context, adaptive: adaptive)) return null;
  if (adaptive) {
    return AmaterasuButton.primary(
      key: Key('$keyPrefix-add'),
      label: label,
      icon: (amaterasuRoundedIconsEnabled ? Icons.add_rounded : Icons.add),
      onPressed: onAdd,
    );
  }
  return IconButton.filled(
    key: Key('$keyPrefix-add'),
    tooltip: label,
    style: IconButton.styleFrom(
      backgroundColor: AmaterasuColors.accentBudget,
      foregroundColor: amaterasuReadableButtonsEnabled
          ? AmaterasuColors.onAccent
          : null,
    ),
    onPressed: onAdd,
    icon: const Icon(
      (amaterasuRoundedIconsEnabled ? Icons.add_rounded : Icons.add),
    ),
  );
}

/// The round "+" at the bottom right (phone, with the switch on).
Widget? tripSectionFloatingAdd(
  BuildContext context, {
  required String keyPrefix,
  required String label,
  required VoidCallback onAdd,
  bool adaptive = amaterasuAdaptiveAddButtonEnabled,
}) {
  if (!tripSectionAddIsFloating(context, adaptive: adaptive)) return null;
  return FloatingActionButton(
    key: Key('$keyPrefix-add'),
    tooltip: label,
    backgroundColor: AmaterasuColors.accentBudget,
    foregroundColor: AmaterasuColors.onAccent,
    onPressed: onAdd,
    child: const Icon(
      (amaterasuRoundedIconsEnabled ? Icons.add_rounded : Icons.add),
    ),
  );
}
