// Spese v2, blocco H: la riga sotto il titolo della card di una spesa come
// nella tavola SpeseHome: "Cibo · pagato da yato" e, se partecipi, "tua
// parte 14 €". La tua parte è quella già calcolata dal server (snapshot):
// qui si mostra soltanto. I nomi sono quelli già letti per i conti.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_api.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_table_sort.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// The user's share of a shared expense, as computed by the server; null
/// when the user takes no part (or the data is missing).
(int, String)? speseV2YourShare(Map<String, dynamic> data, String uid) {
  final snap = data['snapshot'];
  if (snap is! Map || snap['shares'] is! Map) return null;
  final mine = (snap['shares'] as Map)[uid];
  if (mine is! Map || mine['minorUnits'] is! int) return null;
  final units = mine['minorUnits'] as int;
  if (units <= 0) return null;
  return (units, mine['currency']?.toString() ?? '');
}

class SpeseV2CardLine extends StatelessWidget {
  const SpeseV2CardLine({
    super.key,
    required this.api,
    required this.data,
    required this.category,
    required this.private,
  });

  final BudgetApi api;
  final Map<String, dynamic> data;
  final String category;
  final bool private;

  static const _style = TextStyle(
    color: AmaterasuColors.textSecondary,
    fontSize: AmaterasuTextSize.bodySmall,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (private) return Text(category, style: _style);
    String? uid;
    try {
      uid = api.currentUid;
    } catch (_) {
      uid = null;
    }
    final share = uid == null ? null : speseV2YourShare(data, uid);
    return FutureBuilder<Map<String, String>>(
      future: api.travelerNameMap.catchError(
        (Object _) => const <String, String>{},
      ),
      builder: (context, names) {
        final payers = speseV2PayersOf(data, names.data ?? const {});
        return Wrap(
          spacing: AmaterasuSpacing.sm,
          children: [
            Text(
              payers.isEmpty
                  ? category
                  : l10n.speseCardPaidBy(category, payers),
              style: _style,
            ),
            if (share != null)
              Text(
                l10n.speseCardYourShare(
                  BudgetMoneyFormatter.format(share.$1, share.$2),
                ),
                key: const Key('spese-v2-your-share'),
                style: _style.copyWith(color: AmaterasuColors.textPrimary),
              ),
          ],
        );
      },
    );
  }
}
