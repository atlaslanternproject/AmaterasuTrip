// "Al volo" della barra Durante (passo 6j, decisione 4 del 15/12/2026):
// popup con Spesa e Nota, che aprono la loro pagina del viaggio. Con
// amaterasuSpeseV2Enabled, Spesa apre la Spesa veloce (Spese v2, passo 2c).
// Con amaterasuPhasesV2Enabled le scelte sono quelle della tavola
// DuranteAggiungi (trip_quick_add_v2.dart).

import 'package:flutter/material.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/memories/widgets/trip_evening_memory_sheet.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_entry_currency.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_create.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'trip_quick_add_v2.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_money_tiles.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';

Future<void> showTripQuickAdd(BuildContext context, String tripId) async {
  final l10n = AppLocalizations.of(context)!;
  final route = amaterasuPhasesV2Enabled
      ? await showTripQuickAddChoices(context, tripId)
      : await showAmaterasuSheet<String>(
          context,
          builder: (sheet) {
            Widget choice(
              String key,
              IconData icon,
              String t,
              String s,
              String r,
            ) => ListTile(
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
  if (route == null || !context.mounted) return;
  if (route == 'photos') {
    final folder = ProviderScope.containerOf(
      context,
      listen: false,
    ).read(tripProvider(tripId)).value?.cloudArchive?.folderUrl;
    if (folder == null) {
      context.go('/trips/$tripId/more/memories');
      return;
    }
    await AmaterasuLinkOpener.openWebLink(
      context,
      folder,
      invalidMessage: l10n.commonLinkInvalid,
      failedMessage: l10n.commonLinkOpenFailed,
      copyLabel: l10n.commonLinkCopy,
    );
    return;
  }
  // Blocco D: "Nota del giorno" apre il ricordo della sera.
  if (amaterasuSectionsV2Enabled && route.endsWith('/more/memories')) {
    await showTripEveningMemory(context, tripId);
    return;
  }
  if (amaterasuSpeseV2Enabled && route.endsWith('/more/expenses')) {
    final api = ProviderScope.containerOf(
      context,
      listen: false,
    ).read(tripStaysBudgetApiProvider(tripId));
    final currency =
        amaterasuDefaultEntryCurrency(context) ?? await api.tripCurrency();
    if (context.mounted) {
      final saved = await showSpeseV2Quick(
        context,
        api: api,
        currency: currency,
      );
      // Ottavo giro, blocco J (G15): the Home reads the totals again and
      // says that the expense is saved.
      if (amaterasuDuranteDopoEnabled && saved && context.mounted) {
        ProviderScope.containerOf(
          context,
          listen: false,
        ).invalidate(tripHomeExpensesProvider(tripId));
        showAmaterasuMessage(context, AppLocalizations.of(context)!.speseSaved);
      }
    }
    return;
  }
  context.go(route);
}
