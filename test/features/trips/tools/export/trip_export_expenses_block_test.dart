// Spese v2, passo 4c: "Report spese" nella pagina Esporta scarica il CSV o
// apre la pagina da stampare con lo stesso scrittore del report di oggi.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/budget/export/budget_export_model.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/features/trips/tools/export/trip_export_expenses_block.dart';

import '../../budget/support/fake_budget_api.dart';

void main() {
  testWidgets('CSV and PDF from the Export page', (tester) async {
    final files = <String>[];
    var printed = 0;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          tripStaysBudgetApiProvider.overrideWith((ref, id) => FakeBudgetApi()),
        ],
        child: budgetTestApp(
          TripExportExpensesBlock(
            tripId: 'trip1',
            load: (_) async => BudgetExport.fromDocs(
              shared: const [],
              personal: const [],
              refundsByTitle: const {},
              nameOf: (uid) => uid,
            ),
            download: (name, mime, text) {
              files.add(name);
              return true;
            },
            print: (html) {
              printed++;
              return true;
            },
          ),
        ),
      ),
    );
    expect(find.text('Report spese'), findsOneWidget);
    await tester.tap(find.byKey(const Key('export-expenses-csv')));
    await tester.pumpAndSettle();
    expect(files, ['spese.csv']);
    await tester.tap(find.byKey(const Key('export-expenses-pdf')));
    await tester.pumpAndSettle();
    expect(printed, 1);
  });
}
