// Titolo di un gruppo di voci nelle pagine delle impostazioni (nato in
// Accessibilità, giro 2 blocco D anche in Privacy): oro, in maiuscolo e
// spaziato con amaterasuSpacesV2Enabled; dal settimo giro (blocco E) lo
// stesso titolo anche in Altro e nelle Impostazioni del viaggio.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class AmaterasuGroupLabel extends StatelessWidget {
  const AmaterasuGroupLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(
      top: AmaterasuSpacing.md,
      bottom: AmaterasuSpacing.xs,
    ),
    child: Text(
      amaterasuSpacesV2Enabled || amaterasuTitoliNomiEnabled
          ? text.toUpperCase()
          : text,
      style: TextStyle(
        color: AmaterasuColors.accentGold,
        fontWeight: FontWeight.w700,
        letterSpacing: amaterasuSpacesV2Enabled || amaterasuTitoliNomiEnabled
            ? 1.2
            : null,
      ),
    ),
  );
}
