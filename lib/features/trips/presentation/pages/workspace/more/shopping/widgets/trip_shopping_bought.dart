// Shopping e spese: la spesa collegata a un acquisto (categoria shopping) e
// "Comprato" dalla card. Con amaterasuSpeseV2Enabled (Spese v2, passo 2e),
// segnare "Comprato" apre la spesa già compilata; si può chiudere e saltare.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_api.dart';
import 'package:amaterasutrip/features/trips/sections/data/trip_section_store.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_expense_actions.dart';
import 'package:amaterasutrip/features/trips/shopping/models/trip_shopping_item.dart';

/// The expense linked to [item]: the real price if known, else the estimate.
TripSectionExpenseTarget tripShoppingExpenseTarget(
  TripSectionStore<TripShoppingItem> store,
  TripShoppingItem item,
) {
  final real = item.actualCostMinorUnits != null;
  return TripSectionExpenseTarget(
    keyPrefix: 'shopping',
    id: item.id,
    title: item.name,
    category: 'shopping',
    minorUnits: real
        ? item.actualCostMinorUnits
        : item.estimatedCostMinorUnits,
    currency: real ? item.actualCostCurrency : item.estimatedCostCurrency,
    expenseId: item.expenseId,
    link: (expenseId) => store.linkExpense(item, expenseId),
  );
}

/// Toggles "Comprato"; with Spese v2 a new purchase without an expense
/// opens the expense popup, already filled in.
Future<void> tripShoppingToggleBought(
  BuildContext context, {
  required TripSectionStore<TripShoppingItem> store,
  required BudgetApi api,
  required TripShoppingItem item,
  required String? uid,
  required VoidCallback onFailed,
}) async {
  try {
    await store.update(item.toggled(uid));
  } catch (_) {
    return onFailed();
  }
  if (!amaterasuSpeseV2Enabled || item.bought || item.expenseId != null) {
    return;
  }
  if (!context.mounted) return;
  await createTripSectionExpense(
    context,
    api,
    tripShoppingExpenseTarget(store, item),
  );
}
