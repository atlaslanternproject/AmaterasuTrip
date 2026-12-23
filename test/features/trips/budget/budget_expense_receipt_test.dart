// Giro 12, blocco A: "Ricevuta" nella spesa. Salva solo un link https,
// poi mostra Apri e Togli; Togli chiede conferma al centro e dice che il
// file resta su Drive; se il server rifiuta il link resta com'era.
// Provato a 390 px con testo al 100% e al 200%.

import 'package:amaterasutrip/features/trips/budget/presentation/budget_expense_receipt.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const _link = 'https://drive.google.com/file/d/abc/view';

Future<List<String?>> _pump(
  WidgetTester tester, {
  double scale = 1,
  Map<String, dynamic> expense = const {'title': 'Cena'},
  bool fail = false,
}) async {
  final calls = <String?>[];
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('it'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(scale)),
        child: child!,
      ),
      home: Scaffold(
        body: SingleChildScrollView(
          child: BudgetExpenseReceipt(
            tripId: 't1',
            expenseId: 'e1',
            expense: expense,
            save: (link) async {
              calls.add(link);
              if (fail) throw StateError('server');
            },
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return calls;
}

void main() {
  for (final scale in [1.0, 2.0]) {
    testWidgets('aggiungi e togli a 390 px, testo $scale', (tester) async {
      final calls = await _pump(tester, scale: scale);
      expect(
        find.textContaining(RegExp(r'^ricevuta$', caseSensitive: false)),
        findsOneWidget,
      );
      expect(find.textContaining('non cambia gli importi'), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('budget-receipt-field')),
        'http://example.com/r.pdf',
      );
      await tester.ensureVisible(find.byKey(const Key('budget-receipt-save')));
      await tester.tap(find.byKey(const Key('budget-receipt-save')));
      await tester.pumpAndSettle();
      expect(calls, isEmpty);
      expect(find.textContaining('https://'), findsWidgets);

      await tester.enterText(
        find.byKey(const Key('budget-receipt-field')),
        ' $_link ',
      );
      await tester.ensureVisible(find.byKey(const Key('budget-receipt-save')));
      await tester.tap(find.byKey(const Key('budget-receipt-save')));
      await tester.pumpAndSettle();
      expect(calls, [_link]);
      expect(find.byKey(const Key('budget-receipt-open')), findsOneWidget);
      expect(find.text('Apri'), findsOneWidget);
      // Let the short message go away, like a person reading it.
      await tester.pump(const Duration(seconds: 6));
      await tester.pumpAndSettle();

      await tester.ensureVisible(
        find.byKey(const Key('budget-receipt-remove')),
      );
      await tester.tap(find.byKey(const Key('budget-receipt-remove')));
      await tester.pumpAndSettle();
      final body = find.textContaining('resta nella cartella Drive');
      expect(body, findsOneWidget);
      final center = tester.getCenter(body);
      expect((center.dx - 195).abs() < 60, isTrue);
      await tester.ensureVisible(find.text('Togli').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Togli').last);
      await tester.pumpAndSettle();
      expect(calls, [_link, null]);
      expect(find.byKey(const Key('budget-receipt-field')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('una ricevuta già salvata mostra Apri e Togli', (tester) async {
    await _pump(tester, expense: const {'title': 'Cena', 'link': _link});
    expect(find.byKey(const Key('budget-receipt-open')), findsOneWidget);
    expect(find.byKey(const Key('budget-receipt-field')), findsNothing);
  });

  testWidgets('Annulla nel popup non toglie niente', (tester) async {
    final calls = await _pump(
      tester,
      expense: const {'title': 'Cena', 'link': _link},
    );
    await tester.ensureVisible(find.byKey(const Key('budget-receipt-remove')));
    await tester.tap(find.byKey(const Key('budget-receipt-remove')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Annulla'));
    await tester.pumpAndSettle();
    expect(calls, isEmpty);
    expect(find.byKey(const Key('budget-receipt-open')), findsOneWidget);
  });

  testWidgets('se il server rifiuta, il link resta com’era', (tester) async {
    final calls = await _pump(tester, fail: true);
    await tester.enterText(
      find.byKey(const Key('budget-receipt-field')),
      _link,
    );
    await tester.ensureVisible(find.byKey(const Key('budget-receipt-save')));
    await tester.tap(find.byKey(const Key('budget-receipt-save')));
    await tester.pumpAndSettle();
    expect(calls, [_link]);
    expect(find.textContaining('Non sono riuscito'), findsOneWidget);
    expect(find.byKey(const Key('budget-receipt-field')), findsOneWidget);
  });
}
