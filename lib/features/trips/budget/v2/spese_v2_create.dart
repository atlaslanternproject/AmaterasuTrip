// Spese v2: un solo punto sceglie il popup "Nuova spesa". Con
// amaterasuSpeseV2Enabled spento resta il dialogo di oggi, identico; acceso
// apre il popup a passi. Anche la "Spesa veloce" di Al volo passa da qui.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_api.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_create_dialog.dart';
import 'spese_v2_expense_form.dart';

/// The "new expense" popup: today's dialog, or the Spese v2 steps.
Widget speseV2CreateDialog({
  required BudgetApi api,
  required String currency,
  String? initialTitle,
  String? initialCategory,
  DateTime? initialDate,
  int? initialMinorUnits,
  (String, String)? source,
  ValueChanged<String>? onCreated,
  ValueChanged<bool>? onCreatedShared,
}) {
  if (!amaterasuSpeseV2Enabled) {
    return BudgetCreateDialog(
      api: api,
      currency: currency,
      initialTitle: initialTitle,
      initialCategory: initialCategory,
      initialDate: initialDate,
      initialMinorUnits: initialMinorUnits,
      source: source,
      onCreated: onCreated,
      onCreatedShared: onCreatedShared,
    );
  }
  return Dialog(
    backgroundColor: AmaterasuColors.surfaceRaised,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AmaterasuRadius.lg),
    ),
    child: SpeseV2ExpenseForm(
      api: api,
      currency: currency,
      initialTitle: initialTitle,
      initialCategory: initialCategory,
      initialDate: initialDate,
      initialMinorUnits: initialMinorUnits,
      source: source,
      onCreated: onCreated,
      onCreatedShared: onCreatedShared,
    ),
  );
}

/// "Spesa veloce" (Al volo, fase Durante): amount and name, split equally
/// among everyone. True when saved.
Future<bool> showSpeseV2Quick(
  BuildContext context, {
  required BudgetApi api,
  required String currency,
}) async {
  final saved = await showAmaterasuSheet<bool>(
    context,
    builder: (_) =>
        SpeseV2ExpenseForm(api: api, currency: currency, quick: true),
  );
  return saved ?? false;
}
