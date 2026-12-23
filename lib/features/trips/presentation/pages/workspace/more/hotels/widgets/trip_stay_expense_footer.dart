// Parte bassa della card di un soggiorno dedicata alla spesa: titolo e
// importo della spesa collegata con "Vedi spesa", oppure "Crea spesa" e
// "Collega spesa esistente" se non ce n'è una.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/features/trips/budget/presentation/budget_shown_amount_text.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_api.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_expense_details_dialog.dart';
import 'package:amaterasutrip/features/trips/stays/data/trip_stays_repository.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_stay_expense_actions.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_personal_expense.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class TripStayExpenseFooter extends StatelessWidget {
  const TripStayExpenseFooter({
    super.key,
    required this.stay,
    required this.api,
    required this.repository,
  });

  final TripStay stay;
  final BudgetApi api;
  final TripStaysRepository repository;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final expenseId = stay.expenseId;
    const accent = TextStyle(color: AmaterasuColors.accentBudget);

    if (expenseId == null) {
      return TripSectionPersonalExpense(
        api: api,
        section: 'stays',
        id: stay.id,
        personal: (context, pid, data) => Padding(
          padding: const EdgeInsets.only(top: AmaterasuSpacing.legacy10),
          child: Wrap(
            key: Key('stay-expense-personal-${stay.id}'),
            spacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Icon(
                Icons.lock_outline_rounded,
                size: 18,
                color: AmaterasuColors.accentBudget,
              ),
              _linkedLine(
                l10n.sectionsExpensePersonalTitle(
                  data['title']?.toString() ?? '',
                ),
                data,
                tripExpenseDocAmount(data),
              ),
              TextButton(
                key: Key('stay-expense-view-${stay.id}'),
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (_) => BudgetExpenseDetailsDialog(
                    expense: data,
                    expenseId: pid,
                    api: api,
                    isPrivate: true,
                  ),
                ),
                child: Text(l10n.staysExpenseView, style: accent),
              ),
            ],
          ),
        ),
        none: Padding(
          padding: const EdgeInsets.only(top: AmaterasuSpacing.sm),
          child: Wrap(
            spacing: 8,
            children: [
              TextButton.icon(
                key: Key('stay-expense-create-${stay.id}'),
                onPressed: () =>
                    createExpenseForStay(context, api, repository, stay),
                icon: const Icon(
                  (amaterasuRoundedIconsEnabled
                      ? Icons.add_card_rounded
                      : Icons.add_card_outlined),
                  size: 18,
                ),
                label: Text(l10n.staysExpenseCreate, style: accent),
              ),
              TextButton.icon(
                key: Key('stay-expense-link-${stay.id}'),
                onPressed: () =>
                    linkExistingExpenseToStay(context, api, repository, stay),
                // P37: same look as "Crea spesa" (icon and accent).
                icon: amaterasuPiccoliEnabled
                    ? const Icon(Icons.link_rounded, size: 18)
                    : null,
                label: Text(
                  l10n.staysExpenseLinkExisting,
                  style: amaterasuPiccoliEnabled
                      ? accent
                      : const TextStyle(color: AmaterasuColors.textSecondary),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return StreamBuilder(
      stream: api.sharedExpenses(),
      builder: (context, snapshot) {
        final docs = snapshot.data?.docs ?? const [];
        final matches = docs.where((doc) => doc.id == expenseId);
        final doc = matches.isEmpty ? null : matches.first;
        if (snapshot.hasData && doc == null) {
          return Padding(
            padding: const EdgeInsets.only(top: AmaterasuSpacing.legacy10),
            child: Text(
              l10n.staysExpenseNotVisible,
              style: const TextStyle(
                color: AmaterasuColors.textMuted,
                fontSize: AmaterasuTextSize.bodySmall,
              ),
            ),
          );
        }
        if (doc == null) return const SizedBox.shrink();
        final data = doc.data();
        final amount = tripStayExpenseAmount(data);
        return Padding(
          padding: const EdgeInsets.only(top: AmaterasuSpacing.legacy10),
          child: Wrap(
            spacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Icon(
                (amaterasuRoundedIconsEnabled
                    ? Icons.receipt_long_rounded
                    : Icons.receipt_long_outlined),
                size: 18,
                color: AmaterasuColors.accentBudget,
              ),
              _linkedLine(
                l10n.staysExpenseLinkedTitle(data['title']?.toString() ?? ''),
                data,
                amount,
              ),
              TextButton(
                key: Key('stay-expense-view-${stay.id}'),
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (_) => BudgetExpenseDetailsDialog(
                    expense: data,
                    expenseId: expenseId,
                    api: api,
                    isPrivate: false,
                  ),
                ),
                child: Text(l10n.staysExpenseView, style: accent),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// The linked expense, its amount in the display currency with the rate of
/// the expense, as in the budget (Extra E7).
Widget _linkedLine(String title, Map<String, dynamic> expense, String amount) {
  const style = TextStyle(
    color: AmaterasuColors.textPrimary,
    fontSize: AmaterasuTextSize.bodySmall,
  );
  final snapshot = expense['snapshot'];
  final total = snapshot is Map ? snapshot['total'] : null;
  final minor = total is Map ? total['minorUnits'] : null;
  final currency = total is Map ? total['currency'] : null;
  if (minor is! int || currency is! String) {
    return Text(
      amount.isEmpty ? title : '$title${_dot()}$amount',
      style: style,
    );
  }
  return BudgetShownAmountText(
    minorUnits: minor,
    currency: currency,
    expense: expense,
    text: (a) => '$title${_dot()}$a',
    style: style,
  );
}

/// Nono giro, blocco D: " · " that does not break, so the amount never
/// goes alone on a new line.
String _dot() => amaterasuBordiLancioEnabled ? '\u00A0·\u00A0' : ' · ';
