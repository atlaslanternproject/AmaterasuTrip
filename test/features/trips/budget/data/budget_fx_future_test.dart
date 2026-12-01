// Test del cambio stimato (1.105.0): per una spesa con data futura non
// esiste ancora il tasso del giorno, quindi si usa l'ultimo tasso segnato
// come stimato; per le date passate resta il tasso storico; i totali del
// budget includono la spesa futura invece di escluderla.

import 'package:amaterasutrip/features/trips/budget/data/budget_fx_service.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_category_totals.dart';
import 'package:flutter_test/flutter_test.dart';

BudgetFxService service(List<Uri> calls) => BudgetFxService(
  load: (url) async {
    calls.add(url);
    return '{"date":"2026-11-30","base":"JPY","quote":"EUR","rate":0.0057}';
  },
);

void main() {
  final future = DateTime.now().add(const Duration(days: 200));

  test('future day: latest rate, marked as estimated', () async {
    final calls = <Uri>[];
    final q = await service(calls).forDay('JPY', 'EUR', future);
    expect(q.estimated, isTrue);
    expect(calls.single.queryParameters.containsKey('date'), isFalse);
    expect(BudgetFxService.convertMinor(62920, 'JPY', 'EUR', q), 35864);
  });

  test('past day: historical rate, not estimated', () async {
    final calls = <Uri>[];
    final q = await service(calls).forDay('JPY', 'EUR', DateTime(2026, 11, 30));
    expect(q.estimated, isFalse);
    expect(calls.single.queryParameters['date'], '2026-11-30');
  });

  test('budget totals include a future expense (estimated rate)', () async {
    final y = future.year.toString().padLeft(4, '0');
    final m = future.month.toString().padLeft(2, '0');
    final d = future.day.toString().padLeft(2, '0');
    final data = <String, dynamic>{
      'expenseDate': '$y-$m-$d',
      'snapshot': {
        'total': {'currency': 'JPY', 'minorUnits': 62920},
      },
    };
    final q = await budgetCategoryQuoteFor(data, 'EUR', service([]));
    expect(q, isNotNull);
    expect(q!.estimated, isTrue);
  });
}
