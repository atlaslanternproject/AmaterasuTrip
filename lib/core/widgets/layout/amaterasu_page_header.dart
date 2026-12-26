// Barra in alto UNICA delle pagine (passo 6s, regola fissa dell'11/12/2026):
// freccia indietro solo se la pagina non è nella barra in basso, titolo
// (serif con l'interruttore 6a), riga piccola facoltativa sotto e azioni a
// destra. Con amaterasuMarginiEnabled freccia e titolo partono dal bordo
// di 16 px, come Filtri e card.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';

class AmaterasuPageHeader extends StatelessWidget {
  const AmaterasuPageHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.onBack,
    this.actions = const [],
  });

  final String title;

  /// Small line under the title, no extra row.
  final Widget? subtitle;

  /// The back arrow; none when null (pages of the bottom bar).
  final VoidCallback? onBack;

  /// Buttons on the right ("Aggiungi" with AmaterasuAddButton).
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final back = onBack;
    return Padding(
      // Settimo giro, blocco C: the same 16 px edge as Filtri and cards.
      padding: const EdgeInsets.fromLTRB(
        amaterasuMarginiEnabled ? AmaterasuSpacing.md : AmaterasuSpacing.sm2,
        AmaterasuSpacing.sm2,
        amaterasuMarginiEnabled
            ? AmaterasuSpacing.md
            : AmaterasuSpacing.legacy20,
        AmaterasuSpacing.sm2,
      ),
      child: Row(
        children: [
          if (back != null) ...[
            IconButton(
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              onPressed: back,
              // Blocco C: the arrow itself on the edge; giro 17: 48x48 to tap.
              style: amaterasuMarginiEnabled
                  ? IconButton.styleFrom(
                      padding: EdgeInsets.zero,
                      alignment: Alignment.centerLeft,
                      minimumSize: const Size(48, 48),
                      visualDensity: VisualDensity.standard,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    )
                  : null,
              icon: const Icon(
                Icons.arrow_back_rounded,
                color: AmaterasuColors.textPrimary,
              ),
            ),
            if (!amaterasuMarginiEnabled)
              const SizedBox(width: AmaterasuSpacing.xs),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AmaterasuColors.textPrimary,
                    fontSize: AmaterasuTextSize.display,
                    fontFamily: AmaterasuFonts.title,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                ?subtitle,
              ],
            ),
          ),
          ...actions,
        ],
      ),
    );
  }
}
