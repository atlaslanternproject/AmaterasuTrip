// "Al volo" della barra Durante (passo 6j, decisione 4 del 15/12/2026):
// popup con Spesa e Nota, che aprono la loro pagina del viaggio.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

Future<void> showTripQuickAdd(BuildContext context, String tripId) async {
  final l10n = AppLocalizations.of(context)!;
  final route = await showAmaterasuSheet<String>(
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
      return Padding(
        padding: const EdgeInsets.all(AmaterasuSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.tripQuickTitle,
              style: const TextStyle(
                color: AmaterasuColors.textPrimary,
                fontSize: AmaterasuTextSize.title,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AmaterasuSpacing.sm),
            choice(
              'quick-expense',
              Icons.receipt_long_rounded,
              l10n.tripQuickExpense,
              l10n.tripQuickExpenseHint,
              '/trips/$tripId/more/expenses',
            ),
            choice(
              'quick-note',
              Icons.notes_rounded,
              l10n.tripQuickNote,
              l10n.tripQuickNoteHint,
              '/trips/$tripId/more/notes',
            ),
          ],
        ),
      );
    },
  );
  if (route != null && context.mounted) context.go(route);
}
