// Spesa di un soggiorno: "Crea spesa" apre il dialogo spese già compilato
// (solo spesa condivisa, categoria Alloggio, data di check-in, importo e
// valuta del costo previsto se c'è) e poi la
// collega; "Collega spesa esistente" sceglie tra le spese condivise.

import 'package:amaterasutrip/core/appearance/amaterasu_entry_currency.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_personal_expense.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_api.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_create_dialog.dart';
import 'package:amaterasutrip/features/trips/stays/data/trip_stays_repository.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

Future<void> _link(
  BuildContext context,
  TripStaysRepository repository,
  TripStay stay,
  String expenseId, {
  required bool justCreated,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  try {
    await repository.linkExpense(
      tripId: stay.tripId,
      stayId: stay.id,
      expenseId: expenseId,
    );
    messenger.showSnackBar(SnackBar(content: Text(l10n.staysExpenseLinked)));
  } catch (_) {
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          justCreated ? l10n.staysExpenseLinkError : l10n.staysSaveError,
        ),
      ),
    );
  }
}

Future<void> createExpenseForStay(
  BuildContext context,
  BudgetApi api,
  TripStaysRepository repository,
  TripStay stay,
) async {
  final cost = stay.estimatedCostMinorUnits;
  final costCurrency = stay.estimatedCostCurrency;
  final hasCost = cost != null && costCurrency != null;
  // With a cost its currency stays; otherwise Appearance, then the trip.
  final preferred = amaterasuDefaultEntryCurrency(context);
  final currency = hasCost
      ? costCurrency
      : (preferred ?? await api.tripCurrency());
  if (!context.mounted) return;
  String? createdId;
  var shared = true;
  await showDialog<bool>(
    context: context,
    // Same look as on the expenses page.
    builder: (dialogContext) => Theme(
      data: Theme.of(dialogContext).copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AmaterasuColors.accentBudget,
          brightness: Brightness.dark,
        ),
      ),
      child: BudgetCreateDialog(
        api: api,
        currency: currency,
        initialTitle: stay.name,
        initialCategory: 'accommodation',
        initialDate: stay.checkInDate,
        initialMinorUnits: hasCost ? cost : null,
        source: ('stays', stay.id),
        onCreated: (id) => createdId = id,
        onCreatedShared: (value) => shared = value,
      ),
    ),
  );
  final id = createdId;
  if (id == null || !context.mounted) return;
  // A personal expense is private: it stays in the author's budget (with
  // "Vai a ...") and is not linked to the shared item, which the other
  // travelers see.
  if (!shared) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          AppLocalizations.of(context)!.sectionsExpensePersonalCreated,
        ),
      ),
    );
    return;
  }
  await _link(context, repository, stay, id, justCreated: true);
}

Future<void> linkExistingExpenseToStay(
  BuildContext context,
  BudgetApi api,
  TripStaysRepository repository,
  TripStay stay,
) async {
  final chosen = await pickTripSectionExpense(context, api, keyPrefix: 'stay');
  if (chosen == null || !context.mounted) return;
  final (id, personal) = chosen;
  if (personal) {
    await linkTripSectionPersonalExpense(context, api, id, ('stays', stay.id));
    return;
  }
  await _link(context, repository, stay, id, justCreated: false);
}

/// Total of an expense document, formatted in its currency.
String _amount(Map<String, dynamic> expense) {
  final total = expense['snapshot'] is Map
      ? (expense['snapshot'] as Map)['total']
      : null;
  if (total is! Map ||
      total['minorUnits'] is! int ||
      total['currency'] is! String) {
    return '';
  }
  return BudgetMoneyFormatter.format(
    total['minorUnits'] as int,
    total['currency'] as String,
  );
}

String tripStayExpenseAmount(Map<String, dynamic> expense) => _amount(expense);
