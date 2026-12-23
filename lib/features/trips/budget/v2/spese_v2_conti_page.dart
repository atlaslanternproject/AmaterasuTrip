// Pagina "Conti" (tavola SpeseConti, giro 2 del 16/12): chi deve a chi,
// con la riga di Hikari, i Conti più corti e i rimborsi da segnare con "Ho
// pagato" e "Confermo". È lo stesso riepilogo dei conti di sempre, aperto
// dal pulsante Conti della situazione: calcoli e dati invariati.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_api.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_user_settlement_summary.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

Future<void> openSpeseConti(
  BuildContext context, {
  required BudgetApi api,
  required String displayCurrency,
}) => Navigator.of(context).push(
  MaterialPageRoute<void>(
    builder: (_) =>
        SpeseV2ContiPage(api: api, displayCurrency: displayCurrency),
  ),
);

class SpeseV2ContiPage extends StatelessWidget {
  const SpeseV2ContiPage({
    super.key,
    required this.api,
    required this.displayCurrency,
  });

  final BudgetApi api;
  final String displayCurrency;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      key: const Key('spese-conti-page'),
      backgroundColor: AmaterasuColors.page,
      appBar: AppBar(
        backgroundColor: AmaterasuColors.page,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.speseContiTitle),
            Text(
              l10n.speseContiSubtitle,
              style: const TextStyle(
                color: AmaterasuColors.textSecondary,
                fontSize: AmaterasuTextSize.label,
              ),
            ),
          ],
        ),
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AmaterasuLayout.listMaxWidth,
          ),
          child: ListView(
            padding: const EdgeInsets.all(AmaterasuSpacing.md),
            children: [
              BudgetUserSettlementSummary(
                api: api,
                displayCurrency: displayCurrency,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
