// Pulsante "Aggiungi" UNICO dell'app (passi 5h e 6s del 15/12/2026). Oggi: "+"
// pieno arancio nell'intestazione. Con amaterasuAdaptiveAddButtonEnabled:
// "+" rotondo in basso a destra sul telefono, pulsante con la parola
// nell'intestazione su tablet e computer. Con amaterasuPageHeaderEnabled il
// "+" del telefono è un quadrato arrotondato 60x60. Stessa chiave per i test.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'amaterasu_button.dart';

/// Whether the "+" of [context] is the round button at the bottom.
bool amaterasuAddIsFloating(
  BuildContext context, {
  bool adaptive = amaterasuAdaptiveAddButtonEnabled,
}) =>
    adaptive &&
    AmaterasuLayout.formatOf(MediaQuery.sizeOf(context).width) ==
        AmaterasuFormat.phone;

/// The add button of the header (null when it floats at the bottom).
Widget? amaterasuHeaderAdd(
  BuildContext context, {
  required String keyPrefix,
  required String label,
  required VoidCallback onAdd,
  bool adaptive = amaterasuAdaptiveAddButtonEnabled,
}) {
  if (amaterasuAddIsFloating(context, adaptive: adaptive)) return null;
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
Widget? amaterasuFloatingAdd(
  BuildContext context, {
  required String keyPrefix,
  required String label,
  required VoidCallback onAdd,
  bool adaptive = amaterasuAdaptiveAddButtonEnabled,
}) {
  if (!amaterasuAddIsFloating(context, adaptive: adaptive)) return null;
  final button = FloatingActionButton(
    key: Key('$keyPrefix-add'),
    shape: amaterasuPageHeaderEnabled
        ? RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
          )
        : null,
    tooltip: label,
    backgroundColor: AmaterasuColors.accentBudget,
    foregroundColor: AmaterasuColors.onAccent,
    onPressed: onAdd,
    child: const Icon(
      (amaterasuRoundedIconsEnabled ? Icons.add_rounded : Icons.add),
    ),
  );
  // Step 6s: a 60x60 rounded square on the phone.
  return amaterasuPageHeaderEnabled
      ? SizedBox.square(dimension: 60, child: button)
      : button;
}
