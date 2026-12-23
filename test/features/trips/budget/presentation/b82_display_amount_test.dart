// Test automatici di b82_display_amount (trips/budget/presentation).
// Casi, ad esempio: "same currency shows original in Italian", "same currency shows original in English".

import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/budget/data/budget_fx_service.dart';
import '../../../../support/soldi_v2.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_display_amount.dart';

void main() {
  Widget screen(
    BudgetDisplayAmount amount, {
    Locale locale = const Locale('it'),
  }) {
    return MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: Scaffold(body: Center(child: amount)),
    );
  }

  // Extra E7 (decided 25/11/2026): no 'Original' line with the same currency.
  testWidgets('same currency shows only the amount in Italian', (tester) async {
    await tester.pumpWidget(
      screen(
        const BudgetDisplayAmount(
          minorUnits: 1250,
          originalCurrency: 'EUR',
          displayCurrency: 'EUR',
        ),
      ),
    );

    expect(find.text(soldi('12,50 EUR', '12,50$nb€')), findsOneWidget);
    expect(find.textContaining('Originale'), findsNothing);
  });

  testWidgets('same currency shows only the amount in English', (tester) async {
    await tester.pumpWidget(
      screen(
        const BudgetDisplayAmount(
          minorUnits: 1250,
          originalCurrency: 'EUR',
          displayCurrency: 'EUR',
        ),
        locale: const Locale('en'),
      ),
    );

    expect(find.text(soldi('12,50 EUR', '12,50$nb€')), findsOneWidget);
    expect(find.textContaining('Original'), findsNothing);
  });

  testWidgets('converted amount keeps original beneath', (tester) async {
    await tester.pumpWidget(
      screen(
        BudgetDisplayAmount(
          minorUnits: 10000,
          originalCurrency: 'EUR',
          displayCurrency: 'JPY',
          quoteLoader: (from, to) async => BudgetFxQuote(
            base: from,
            quote: to,
            rate: 150,
            observedDate: DateTime.utc(2026, 11, 7),
            requestedDate: null,
            source: 'TestProvider',
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text(soldi('15000 JPY', '15.000$nb¥')), findsOneWidget);
    expect(
      find.text(soldi('Originale: 100,00 EUR', 'Originale: 100$nb€')),
      findsOneWidget,
    );
  });

  testWidgets('missing exchange rate never fabricates a value', (tester) async {
    await tester.pumpWidget(
      screen(
        BudgetDisplayAmount(
          minorUnits: 10000,
          originalCurrency: 'EUR',
          displayCurrency: 'JPY',
          quoteLoader: (_, _) async => throw Exception('FX offline'),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('— JPY'), findsOneWidget);
    expect(
      find.text(soldi('Originale: 100,00 EUR', 'Originale: 100$nb€')),
      findsOneWidget,
    );
    expect(find.text('Tasso di cambio non disponibile'), findsOneWidget);
  });
}
