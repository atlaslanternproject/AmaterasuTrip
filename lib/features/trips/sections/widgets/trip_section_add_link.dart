// Secondo passo di "Incolla un link" (blocco D, tavola PopAggiungi): un
// campo per il link e Continua. Restituisce il nome da cercare (o '' se il
// link non lo dice: la ricerca si apre vuota con un avviso).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/places/amaterasu_place_link.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// Chiede il link; null se si chiude senza continuare.
Future<String?> tripSectionAskLink(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  final field = TextEditingController();
  return showAmaterasuSheet<String>(
    context,
    builder: (sheet) {
      void go() {
        final query = amaterasuPlaceQueryFromLink(field.text);
        if (query == null) {
          showAmaterasuMessageOn(messenger, l10n.sectionsAddPasteLinkUnknown);
        }
        Navigator.pop(sheet, query ?? '');
      }

      return Padding(
        padding: EdgeInsets.fromLTRB(
          AmaterasuSpacing.md,
          AmaterasuSpacing.md,
          AmaterasuSpacing.md,
          AmaterasuSpacing.md + MediaQuery.viewInsetsOf(sheet).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              key: const Key('add-link-field'),
              controller: field,
              autofocus: true,
              keyboardType: TextInputType.url,
              onSubmitted: (_) => go(),
              decoration: InputDecoration(
                labelText: l10n.sectionsAddPasteLinkField,
                hintText: l10n.sectionsAddPasteLinkHint,
              ),
            ),
            const SizedBox(height: AmaterasuSpacing.md),
            AmaterasuButton.primary(
              key: const Key('add-link-go'),
              label: l10n.sectionsAddPasteLinkGo,
              onPressed: go,
            ),
          ],
        ),
      );
    },
  ).whenComplete(field.dispose);
}
