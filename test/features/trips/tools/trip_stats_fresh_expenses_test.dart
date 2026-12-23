// Nono giro, blocco A (G14, G15): Home e Statistiche leggono le spese una
// volta. Con la copia offline il primo risultato arriva dal dispositivo e
// non ha ancora la spesa appena creata dal server: i totali devono venire
// dalla risposta del server, come nella pagina Spese (12,50 €, non 0 €).

// Test doubles of Firestore results: implementing them is intended here.
// ignore_for_file: subtype_of_sealed_class

import 'dart:async';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/budget/data/budget_fresh_snapshot.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/features/trips/tools/stats/trip_stats_data.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../budget/support/fake_budget_api.dart';

class _Meta implements SnapshotMetadata {
  _Meta(this.isFromCache);

  @override
  final bool isFromCache;

  @override
  bool get hasPendingWrites => false;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Query extends FakeQuery {
  _Query(super.docs, {required this.cached});

  final bool cached;

  @override
  SnapshotMetadata get metadata => _Meta(cached);
}

/// The device copy first (without the new expense), then the server.
class _CachedFirstApi extends FakeBudgetApi {
  _CachedFirstApi() : super(uid: 'yato');

  @override
  Stream<QuerySnapshot<Map<String, dynamic>>> sharedExpenses() async* {
    yield _Query(const [], cached: true);
    await Future<void>.delayed(const Duration(milliseconds: 50));
    yield _Query([
      FakeDoc('quick', {
        'title': 'Spesa veloce',
        'category': 'other',
        'expenseDate': '2026-12-22',
        'participantUids': ['yato'],
        'snapshot': {
          'total': {'currency': 'EUR', 'minorUnits': 1250},
          'shares': {
            'yato': {'currency': 'EUR', 'minorUnits': 1250},
          },
          'advances': const {},
        },
      }),
    ], cached: false);
  }
}

void main() {
  test('totals from the server answer, not the device copy', () async {
    final api = _CachedFirstApi();
    final container = ProviderContainer(
      overrides: [tripStaysBudgetApiProvider.overrideWith((ref, _) => api)],
    );
    addTearDown(container.dispose);
    final e = await container.read(tripStatsExpensesLoaderProvider)('t1');
    expect(e, isNotNull);
    expect(e!.totals.total, 1250);
  }, skip: !amaterasuPreview);

  test('offline: after the wait the device copy, as before', () async {
    final only = Stream<QuerySnapshot<Map<String, dynamic>>>.multi((l) {
      l.add(_Query(const [], cached: true));
    });
    final s = await budgetFreshSnapshot(
      only,
      wait: const Duration(milliseconds: 20),
    );
    expect(s.metadata.isFromCache, isTrue);
  });
}
