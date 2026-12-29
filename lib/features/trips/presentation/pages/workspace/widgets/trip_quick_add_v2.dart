// "Al volo" come la tavola DuranteAggiungi (amaterasuPhasesV2Enabled): le
// cinque cose che servono in giro (Spesa veloce, Nota del giorno, Posto
// trovato ora, Segna fatto, Foto nei Ricordi) e "Chiudi". Ognuna apre una
// pagina che esiste già; le foto aprono la cartella Drive se c'è.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_auto_add.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// What the user chose: a route, or 'expense' / 'photos'.
Future<String?> showTripQuickAddChoices(BuildContext context, String tripId) {
  final l10n = AppLocalizations.of(context)!;
  return showAmaterasuSheet<String>(
    context,
    builder: (sheet) {
      Widget choice(String key, IconData icon, String t, String s, String r) =>
          ListTile(
            key: Key(key),
            onTap: () => Navigator.pop(sheet, r),
            leading: CircleAvatar(
              backgroundColor: AmaterasuColors.accentBudget.withValues(
                alpha: 0.15,
              ),
              child: Icon(icon, color: AmaterasuColors.accentBudget),
            ),
            title: Text(
              t,
              style: const TextStyle(color: AmaterasuColors.textPrimary),
            ),
            subtitle: Text(
              s,
              style: const TextStyle(color: AmaterasuColors.textSecondary),
            ),
          );
      final base = '/trips/$tripId';
      return SingleChildScrollView(
        padding: const EdgeInsets.all(AmaterasuSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.tripQuickTitle,
              style: const TextStyle(
                color: AmaterasuColors.textPrimary,
                fontSize: AmaterasuTextSize.title,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              l10n.tripQuickSubtitle,
              style: const TextStyle(color: AmaterasuColors.textSecondary),
            ),
            const SizedBox(height: AmaterasuSpacing.sm),
            choice(
              'quick-expense',
              Icons.receipt_long_rounded,
              l10n.tripQuickFastExpense,
              l10n.tripQuickFastExpenseHint,
              '$base/more/expenses',
            ),
            choice(
              'quick-day-note',
              Icons.edit_note_rounded,
              l10n.tripQuickDayNote,
              l10n.tripQuickDayNoteHint,
              '$base/more/memories',
            ),
            choice(
              'quick-place',
              Icons.add_location_alt_rounded,
              l10n.tripQuickPlace,
              l10n.tripQuickPlaceHint,
              amaterasuAddRoute('$base/more/saved-places'),
            ),
            // Giro 20 (punto 13): an item cannot be marked done (the rules
            // take no new field), so "Segna fatto" is gone.
            if (!amaterasuApriNuovoEnabled)
              choice(
                'quick-done',
                Icons.task_alt_rounded,
                l10n.tripQuickDone,
                l10n.tripQuickDoneHint,
                '$base/itinerary',
              ),
            choice(
              'quick-photos',
              Icons.photo_library_rounded,
              l10n.tripQuickPhoto,
              l10n.tripQuickPhotoHint,
              'photos',
            ),
            const SizedBox(height: AmaterasuSpacing.sm),
            AmaterasuButton.tertiary(
              key: const Key('quick-close'),
              label: l10n.tripQuickClose,
              onPressed: () => Navigator.pop(sheet),
            ),
          ],
        ),
      );
    },
  );
}
