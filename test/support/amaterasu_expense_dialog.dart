// Il popup "Nuova spesa" nei test: il dialogo di prima o il modulo Spese v2
// (amaterasuSpeseV2Enabled). Restituisce quello che ha ricevuto (titolo,
// categoria, data, importo, valuta, origine) e le sue risposte.

import 'package:amaterasutrip/features/trips/budget/presentation/budget_create_dialog.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_expense_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

typedef NewExpenseDialog = ({
  String? title,
  String? category,
  DateTime? date,
  int? minorUnits,
  String currency,
  (String, String)? source,
  ValueChanged<String>? onCreated,
  ValueChanged<bool>? onCreatedShared,
});

/// What the popup on screen received.
NewExpenseDialog newExpenseDialog(WidgetTester tester) {
  final v2 = find.byType(SpeseV2ExpenseForm);
  if (v2.evaluate().isNotEmpty) {
    final d = tester.widget<SpeseV2ExpenseForm>(v2);
    return (
      title: d.initialTitle,
      category: d.initialCategory,
      date: d.initialDate,
      minorUnits: d.initialMinorUnits,
      currency: d.currency,
      source: d.source,
      onCreated: d.onCreated,
      onCreatedShared: d.onCreatedShared,
    );
  }
  final d = tester.widget<BudgetCreateDialog>(find.byType(BudgetCreateDialog));
  return (
    title: d.initialTitle,
    category: d.initialCategory,
    date: d.initialDate,
    minorUnits: d.initialMinorUnits,
    currency: d.currency,
    source: d.source,
    onCreated: d.onCreated,
    onCreatedShared: d.onCreatedShared,
  );
}
