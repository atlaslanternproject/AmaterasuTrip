// Spese v2, passo 4 (PDF unico): il report spese dentro il PDF del viaggio,
// con la spunta nel blocco "PDF del viaggio" (dietro l'interruttore).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:amaterasutrip/features/trips/budget/export/budget_export_model.dart';
import 'package:amaterasutrip/features/trips/budget/export/budget_export_writer.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/features/trips/tools/export/trip_export_data.dart';
import 'package:amaterasutrip/features/trips/tools/export/trip_export_pdf_block.dart';
import 'package:amaterasutrip/features/trips/tools/export/trip_pdf_summary.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/expenses/trip_expenses_export_button.dart';

import '../../budget/support/fake_budget_api.dart';
import '../../sections/support/fake_section_store.dart';

final _trip = Trip(
  id: 't1',
  name: 'Kyoto',
  destination: 'Kyoto',
  startDate: DateTime(2027, 4, 10),
  endDate: DateTime(2027, 4, 12),
  currency: 'EUR',
  ownerUid: 'anna',
  status: TripStatus.active,
  createdAt: null,
  updatedAt: null,
);

BudgetExport _empty() => BudgetExport.fromDocs(
  shared: const [],
  personal: const [],
  refundsByTitle: const {},
  nameOf: (uid) => uid,
);

void main() {
  test('section: titolo e tabelle; extra in coda al PDF del viaggio', () {
    final writer = BudgetExportWriter(
      _empty(),
      TripExpensesExportButton.texts(AppLocalizationsIt(), true),
    );
    final section = writer.section();
    expect(section, startsWith('<h2>'));
    final html = TripPdfSummary.html(
      trip: TripPdfTrip(
        name: 'Kyoto',
        destination: 'Kyoto',
        start: _trip.startDate,
        end: _trip.endDate,
      ),
      data: const TripExportData(),
      l10n: AppLocalizationsIt(),
      dayOf: (d) => '${d.day}/${d.month}',
      timeOf: (t) => t,
      now: DateTime(2027, 4, 1),
      extra: section,
    );
    expect(html, contains(section));
  });

  testWidgets('la spunta aggiunge il report spese al PDF', (tester) async {
    SharedPreferences.setMockInitialValues({});
    bigWindow(tester);
    final printed = <String>[];
    var loads = 0;
    await tester.pumpWidget(
      sectionsTestApp(
        Scaffold(
          body: TripExportPdfBlock(
            tripId: 't1',
            expensesOption: true,
            loadExpenses: (_) async {
              loads++;
              return _empty();
            },
            print: (html) {
              printed.add(html);
              return true;
            },
          ),
        ),
        overrides: [
          tripProvider('t1').overrideWith((ref) => Stream.value(_trip)),
          tripExportLoaderProvider.overrideWithValue(
            (id) async => const TripExportData(),
          ),
          tripStaysBudgetApiProvider.overrideWith((ref, id) => FakeBudgetApi()),
        ],
      ),
    );
    await tester.pumpAndSettle();
    await tapKey(tester, 'export-pdf-open');
    expect(loads, 0);
    expect(printed.single, isNot(contains('Report spese')));
    // Tools v2: the same choice is a box among the parts of the PDF.
    await tapKey(
      tester,
      amaterasuToolsV2Enabled ? 'export-part-expenses' : 'export-pdf-expenses',
    );
    await tapKey(tester, 'export-pdf-open');
    expect(loads, 1);
    expect(printed.last, contains('<h2>Report spese</h2>'));
  });
}
