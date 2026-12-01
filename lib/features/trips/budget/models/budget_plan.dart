// Budget previsto per categoria (Budget 2, punti 1-3, 1.109.0): importo
// previsto per categoria in una valuta; di gruppo (lo imposta
// l'organizzatore, lo leggono i membri) o personale (solo il suo autore).
// Solo un confronto con le spese: nessun saldo o calcolo dei soldi cambia.

import 'package:cloud_firestore/cloud_firestore.dart';

class BudgetPlan {
  const BudgetPlan({required this.currency, this.categories = const {}});

  final String currency;

  /// Planned minor units by category id ('food', 'custom:...').
  final Map<String, int> categories;

  static final _currency = RegExp(r'^[A-Z]{3}$');

  static BudgetPlan? fromMap(Map<String, dynamic>? data) {
    if (data == null) return null;
    final currency = data['currency'];
    final raw = data['categories'];
    if (currency is! String || !_currency.hasMatch(currency) || raw is! Map) {
      return null;
    }
    return BudgetPlan(
      currency: currency,
      categories: {
        for (final e in raw.entries)
          if (e.key is String && e.value is int && (e.value as int) > 0)
            e.key as String: e.value as int,
      },
    );
  }

  Map<String, dynamic> toMap() => {
    'currency': currency,
    'categories': {
      for (final e in categories.entries)
        if (e.value > 0 && e.value <= 9000000000000) e.key: e.value,
    },
  };
}

/// One category compared: planned and spent in the same currency.
class BudgetPlanRow {
  const BudgetPlanRow(this.category, this.planned, this.spent);

  final String category;
  final int planned, spent;

  bool get exceeded => spent > planned;
  int get over => exceeded ? spent - planned : 0;
}

/// Reads and writes the plans (rules: group by the owner, personal by
/// its author).
class BudgetPlanRepository {
  BudgetPlanRepository(this._db, this.tripId);

  final FirebaseFirestore _db;
  final String tripId;

  DocumentReference<Map<String, dynamic>> _group() => _db
      .collection('trips')
      .doc(tripId)
      .collection('budgetPlans')
      .doc('group');

  DocumentReference<Map<String, dynamic>> _personal(String uid) => _db
      .collection('trips')
      .doc(tripId)
      .collection('budgetPrivateOwners')
      .doc(uid)
      .collection('settings')
      .doc('personalPlan');

  Stream<BudgetPlan?> watch({required String? personalUid}) =>
      (personalUid == null ? _group() : _personal(personalUid)).snapshots().map(
        (s) => BudgetPlan.fromMap(s.data()),
      );

  Future<void> save(
    BudgetPlan plan, {
    required String uid,
    required bool personal,
  }) => (personal ? _personal(uid) : _group()).set({
    ...plan.toMap(),
    'updatedAt': FieldValue.serverTimestamp(),
    if (!personal) 'updatedByUid': uid,
  });
}
