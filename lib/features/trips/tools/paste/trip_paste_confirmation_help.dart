// Parte d'aiuto di "Incolla una conferma" (correzioni del 16/12, blocco F):
// i cinque passi in parole semplici (apri la mail, seleziona tutto, copia,
// incolla, Controlla e salva) e un esempio di cosa viene letto.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripPasteConfirmationHelp extends StatelessWidget {
  const TripPasteConfirmationHelp({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final steps = [
      l10n.pasteStep1,
      l10n.pasteStep2,
      l10n.pasteStep3,
      l10n.pasteStep4,
      l10n.pasteStep5,
    ];
    const small = TextStyle(
      color: AmaterasuColors.textSecondary,
      fontSize: AmaterasuTextSize.label,
    );
    return Column(
      key: const Key('paste-help'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < steps.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: AmaterasuSpacing.xs),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: AmaterasuSpacing.lg,
                  child: Text(
                    '${i + 1}.',
                    style: const TextStyle(
                      color: AmaterasuColors.accentGold,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    steps[i],
                    key: Key('paste-step-${i + 1}'),
                    style: const TextStyle(color: AmaterasuColors.textPrimary),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: AmaterasuSpacing.sm),
        Text(l10n.pasteExampleTitle, style: small),
        const SizedBox(height: AmaterasuSpacing.xs),
        Container(
          key: const Key('paste-example'),
          padding: const EdgeInsets.all(AmaterasuSpacing.sm),
          decoration: BoxDecoration(
            color: AmaterasuColors.popupBubble,
            border: Border.all(color: AmaterasuColors.popupBubbleBorder),
            borderRadius: BorderRadius.circular(AmaterasuRadius.md),
          ),
          child: Text(
            l10n.pasteExample,
            style: small.copyWith(fontFamily: 'monospace'),
          ),
        ),
      ],
    );
  }
}
