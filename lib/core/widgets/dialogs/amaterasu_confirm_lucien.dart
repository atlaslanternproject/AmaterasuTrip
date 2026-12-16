// Conferma nella card comune dei popup (blocco B, tavola PopElimina):
// Hikari dice il testo nel fumetto, sotto il titolo; alla seconda conferma
// delle azioni distruttive compare la pillola rossa "Tocca di nuovo".
// Pulsanti affiancati al centro: Annulla (testo) e conferma.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'amaterasu_popup_card.dart';

Widget amaterasuConfirmCard(
  BuildContext context, {
  required HikariMood mood,
  required String title,
  required String body,
  required bool second,
  required bool destructive,
  required String keyPrefix,
  required String cancelLabel,
  required String confirmLabel,
  required VoidCallback onConfirm,
}) => AmaterasuPopupCard(
  keyPrefix: keyPrefix,
  mood: mood,
  line: body,
  title: title,
  content: second
      ? Container(
          key: Key('$keyPrefix-again'),
          padding: const EdgeInsets.symmetric(
            horizontal: AmaterasuSpacing.sm2,
            vertical: AmaterasuSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: AmaterasuColors.error.withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
            border: Border.all(
              color: AmaterasuColors.error.withValues(alpha: 0.5),
            ),
          ),
          child: Text(
            AppLocalizations.of(context)!.uiConfirmAgain,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AmaterasuColors.textPrimary,
              fontSize: AmaterasuTextSize.body,
            ),
          ),
        )
      : null,
  actions: [
    TextButton(
      key: Key('$keyPrefix-cancel'),
      onPressed: () => Navigator.pop(context, false),
      child: Text(cancelLabel),
    ),
    AmaterasuButton(
      key: Key('$keyPrefix-ok'),
      kind: destructive
          ? AmaterasuButtonKind.destructive
          : AmaterasuButtonKind.primary,
      label: confirmLabel,
      onPressed: onConfirm,
    ),
  ],
);
