// "Comprato" / "In valigia" nella card grande di Shopping e valigia:
// interruttore allineato (giro 2) e, dal sesto giro (G13,
// amaterasuShoppingV2Enabled), un pulsante come le altre azioni.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_block_stack.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// "Comprato" / "In valigia" box in the big card.
class TripSectionDoneBox extends StatelessWidget {
  const TripSectionDoneBox({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;

  /// Null: "Comprato" cannot be taken back (nono giro, blocco A).
  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context) => Material(
    type: MaterialType.transparency,
    // Sesto giro (G13): a button, like the other actions of the card.
    child: amaterasuShoppingV2Enabled
        // Giro 14 (punto 12): lo spazio standard sopra, non attaccato.
        ? Container(
            padding: const EdgeInsets.only(top: AmaterasuBlockStack.gap),
            alignment: Alignment.centerLeft,
            child: value
                ? AmaterasuButton.secondary(
                    icon: Icons.check_circle_rounded,
                    label: label,
                    onPressed: onChanged,
                  )
                : AmaterasuButton.primary(
                    icon: Icons.shopping_cart_checkout_rounded,
                    label: AppLocalizations.of(context)!.shoppingMarkBought,
                    onPressed: onChanged,
                  ),
          )
        // Giro 2: an aligned switch, not a loose check box.
        : amaterasuRitocchiEnabled
        ? SwitchListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            value: value,
            onChanged: onChanged == null ? null : (_) => onChanged!(),
            title: Text(
              label,
              style: const TextStyle(color: AmaterasuColors.textPrimary),
            ),
          )
        : CheckboxListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            activeColor: AmaterasuColors.accentBudget,
            value: value,
            onChanged: onChanged == null ? null : (_) => onChanged!(),
            title: Text(
              label,
              style: const TextStyle(
                color: AmaterasuColors.textPrimary,
                fontSize: AmaterasuTextSize.body,
              ),
            ),
          ),
  );
}
