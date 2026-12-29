// Giro 20 (punti 28-32): Avanti si ferma al passo col campo vuoto e dice
// cosa manca, l'errore sparisce appena il campo va bene, Hikari non
// festeggia gli errori, la divisione in % ha il simbolo e quanto manca,
// Modifica spesa aggiorna chi ha pagato e dice cosa non torna.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/widgets/feedback/amaterasu_toast.dart';
import 'package:amaterasutrip/core/widgets/feedback/amaterasu_toast_hikari.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_revision_check.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_expense_form.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/shopping/editor/trip_shopping_editors.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';

import '../budget/support/fake_budget_api.dart';
import '../sections/support/fake_section_store.dart';

void _size(WidgetTester tester, double width) {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Future<void> _open(WidgetTester tester, Widget form) async {
  await tester.pumpWidget(
    budgetTestApp(
      Builder(
        builder: (context) => TextButton(
          onPressed: () => showDialog<bool>(
            context: context,
            builder: (_) => Dialog(child: form),
          ),
          child: const Text('open'),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

void main() {
  // The giro 20 changes are behind the 2.1.0 and preview switches: with
  // them off (check_all) these tests have nothing to check.
  group('giro 20', () {
    final l10n = AppLocalizationsIt();

    for (final width in [360.0, 390.0, 1280.0]) {
      testWidgets('Shopping: Avanti stops on an empty name ($width px)', (
        tester,
      ) async {
        _size(tester, width);
        await tester.pumpWidget(
          ProviderScope(
            overrides: sectionsTestOverrides(),
            child: MaterialApp(
              locale: const Locale('it'),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: TripShoppingEditor(
                  tripId: 't',
                  authorUid: 'u',
                  memberNames: const {'u': 'yato'},
                  defaultCurrency: 'EUR',
                  onSave: (_) async {},
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        final missing = l10n.sectionsErrRequired(l10n.shoppingName);
        expect(find.text(missing), findsOneWidget);
        await tester.tap(find.byKey(const Key('shopping-step-next')));
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('shopping-name')), findsOneWidget);
        await tester.enterText(find.byKey(const Key('shopping-name')), 'Tè');
        await tester.pumpAndSettle();
        expect(find.text(missing), findsNothing);
        await tester.tap(find.byKey(const Key('shopping-step-next')));
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('shopping-name')), findsNothing);
      });

      testWidgets('Nuova spesa: Avanti stops on the amount ($width px)', (
        tester,
      ) async {
        _size(tester, width);
        final api = FakeBudgetApi(
          members: const [
            {'uid': 'A', 'name': 'yato'},
          ],
        );
        await _open(tester, SpeseV2ExpenseForm(api: api, currency: 'EUR'));
        await tester.enterText(find.byKey(const Key('spese-v2-title')), 'Bus');
        await tester.pumpAndSettle();
        expect(find.text(l10n.speseErrorAmount), findsOneWidget);
        await tester.tap(find.byKey(const Key('spese-v2-step-next')));
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('spese-v2-amount')), findsOneWidget);
        await tester.enterText(find.byKey(const Key('spese-v2-amount')), '10');
        await tester.pumpAndSettle();
        expect(find.text(l10n.speseErrorAmount), findsNothing);
        await tester.tap(find.byKey(const Key('spese-v2-step-next')));
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('spese-v2-amount')), findsNothing);
      });
    }

    testWidgets('point 31: "%" split has the sign and what is left', (
      tester,
    ) async {
      _size(tester, 390);
      final api = FakeBudgetApi(
        members: const [
          {'uid': 'A', 'name': 'yato'},
          {'uid': 'B', 'name': 'hikari'},
        ],
      );
      await _open(tester, SpeseV2ExpenseForm(api: api, currency: 'EUR'));
      await tester.enterText(find.byKey(const Key('spese-v2-amount')), '10');
      await tester.enterText(find.byKey(const Key('spese-v2-title')), 'Bus');
      await tester.pumpAndSettle();
      for (var i = 0; i < 2; i++) {
        await tester.tap(find.byKey(const Key('spese-v2-step-next')));
        await tester.pumpAndSettle();
      }
      await tester.tap(find.byKey(const Key('spese-v2-split-percent')));
      await tester.pumpAndSettle();
      expect(find.text('%'), findsWidgets);
      await tester.enterText(find.byKey(const Key('spese-v2-value-A')), '60');
      await tester.pumpAndSettle();
      expect(find.text(l10n.speseSplitPercentLeft('40')), findsOneWidget);
      await tester.tap(find.byKey(const Key('spese-v2-step-next')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('spese-v2-value-A')), findsOneWidget);
      await tester.enterText(find.byKey(const Key('spese-v2-value-B')), '40');
      await tester.pumpAndSettle();
      expect(find.text(l10n.speseSplitPercentDone), findsOneWidget);
    });

    test('point 30: Hikari celebrates only a success', () {
      expect(amaterasuToastMood(AmaterasuToastKind.success), HikariMoods.toast);
      expect(
        amaterasuToastMood(AmaterasuToastKind.warning),
        isNot(HikariMoods.toast),
      );
      expect(
        amaterasuToastMood(AmaterasuToastKind.info),
        isNot(HikariMoods.toast),
      );
    });

    group('point 32: Modifica spesa', () {
      String money(int m) =>
          '${m ~/ 100},${(m % 100).toString().padLeft(2, '0')}';
      String? problem({
        int? total = 3000,
        Map<String, int?> shares = const {'A': 1500, 'B': 1500},
        Map<String, int?> payers = const {'A': 3000, 'B': 0},
        String status = 'paid',
      }) => BudgetRevisionCheck.problem(
        l10n: l10n,
        total: total,
        shares: shares,
        payers: payers,
        status: status,
        nameOf: (uid) => uid == 'A' ? 'yato' : 'hikari',
        money: money,
      );

      test('a single payer follows the total', () {
        expect(BudgetRevisionCheck.singlePayer({'A': 2000, 'B': 0}, 2000), 'A');
        expect(
          BudgetRevisionCheck.singlePayer({'A': 1000, 'B': 1000}, 2000),
          isNull,
        );
        expect(
          BudgetRevisionCheck.singlePayer({'A': 500, 'B': 0}, 2000),
          isNull,
        );
      });

      test('everything adds up: no problem', () => expect(problem(), isNull));

      test('each error says what does not add up', () {
        expect(problem(total: null), l10n.budgetRevisionBadTotal);
        expect(
          problem(shares: const {'A': 1500, 'B': null}),
          l10n.budgetRevisionBadAmount('hikari'),
        );
        expect(
          problem(shares: const {'A': 1000, 'B': 1500}),
          l10n.budgetRevisionSharesOff('25,00', '30,00'),
        );
        expect(
          problem(payers: const {'A': 2000, 'B': 2000}),
          l10n.budgetRevisionPaidOver('40,00', '30,00'),
        );
        expect(
          problem(payers: const {'A': 2000, 'B': 0}),
          l10n.budgetRevisionPaidShort('20,00', '30,00'),
        );
        expect(problem(status: 'planned'), l10n.budgetRevisionPlannedPaid);
        expect(
          problem(status: 'outstanding'),
          l10n.budgetRevisionOutstandingFull('30,00'),
        );
      });
    });
  }, skip: !(amaterasu210 && amaterasuPreview));
}
