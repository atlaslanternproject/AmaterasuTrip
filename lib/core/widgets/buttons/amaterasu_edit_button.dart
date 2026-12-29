// Pulsante "Modifica" uguale in tutta l'app: matita oro in alto nella
// card; su schermo largo (almeno 600 punti) matita con la parola
// "Modifica". Giro 20: chi lo mette in una riga stretta può chiedere
// solo la matita (compact), così il titolo accanto non si schiaccia.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';

class AmaterasuEditButton extends StatelessWidget {
  const AmaterasuEditButton({super.key, required this.onPressed, this.compact});

  final VoidCallback? onPressed;

  /// True: only the pencil; false: always the word; null: by the screen.
  final bool? compact;

  @override
  Widget build(BuildContext context) {
    final label = AppLocalizations.of(context)!.uiEdit;
    const icon = Icon(
      (amaterasuRoundedIconsEnabled ? Icons.edit_rounded : Icons.edit_outlined),
      color: AmaterasuColors.accentGold,
    );
    final wide = MediaQuery.sizeOf(context).width >= AmaterasuLayout.tabletFrom;
    if (!(compact ?? !wide)) {
      return TextButton.icon(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          foregroundColor: AmaterasuColors.accentGold,
        ),
        icon: icon,
        label: Text(label),
      );
    }
    return IconButton(tooltip: label, onPressed: onPressed, icon: icon);
  }
}
