// Esportazione dei propri dati e backup (1.114.0, GDPR art. 20): un solo
// file JSON creato nel browser, senza server. Contiene il profilo, le
// segnalazioni e, per ogni viaggio di cui si fa parte, il viaggio e i dati
// che l'utente può già leggere nell'app (sezioni, note e checklist
// condivise più le proprie private, spese condivise in cui partecipa, le
// proprie spese e il proprio budget privati). Letto una volta, al tocco.

import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

/// Reads one document ({id, data}) or a query; injectable for the tests.
abstract class PersonalDataReader {
  Future<Map<String, dynamic>?> doc(String path);

  /// [where]: (field, value) equality; [contains]: (field, value)
  /// array-contains.
  Future<List<(String, Map<String, dynamic>)>> list(
    String path, {
    List<(String, Object)> where = const [],
    (String, Object)? contains,
  });
}

class FirestorePersonalDataReader implements PersonalDataReader {
  FirestorePersonalDataReader(this._db);

  final FirebaseFirestore _db;

  @override
  Future<Map<String, dynamic>?> doc(String path) async =>
      (await _db.doc(path).get()).data();

  @override
  Future<List<(String, Map<String, dynamic>)>> list(
    String path, {
    List<(String, Object)> where = const [],
    (String, Object)? contains,
  }) async {
    Query<Map<String, dynamic>> q = _db.collection(path);
    for (final (field, value) in where) {
      q = q.where(field, isEqualTo: value);
    }
    if (contains case (final field, final value)) {
      q = q.where(field, arrayContains: value);
    }
    return [for (final d in (await q.get()).docs) (d.id, d.data())];
  }
}

abstract final class PersonalDataExport {
  /// Sections read whole (members read them in the app).
  static const sections = [
    'stays',
    'transports',
    'reservations',
    'restaurants',
    'savedPlaces',
    'shoppingItems',
    'memories',
    'itinerary',
    'bucketList',
    'sectionCategories',
  ];

  /// Firestore values made JSON (dates as ISO text).
  static Object? jsonable(Object? v) => switch (v) {
    Timestamp t => t.toDate().toUtc().toIso8601String(),
    DateTime d => d.toUtc().toIso8601String(),
    GeoPoint g => {'latitude': g.latitude, 'longitude': g.longitude},
    DocumentReference r => r.path,
    Map m => {for (final e in m.entries) '${e.key}': jsonable(e.value)},
    List l => [for (final x in l) jsonable(x)],
    _ => v,
  };

  static Future<List<Map<String, Object?>>> _safe(
    Future<List<(String, Map<String, dynamic>)>> read,
  ) async {
    try {
      return [
        for (final (id, data) in await read)
          {'id': id, ...(jsonable(data)! as Map<String, Object?>)},
      ];
    } catch (_) {
      // A part that cannot be read is left out; the rest is exported.
      return const [];
    }
  }

  /// One trip as the user can read it (export, and the offline copy).
  static Future<Map<String, Object?>> trip(
    PersonalDataReader r,
    String uid,
    String tripId,
    Map<String, dynamic> trip,
  ) async {
    final t = 'trips/$tripId';
    final mine = 'trips/$tripId/budgetPrivateOwners/$uid';
    return {
      'id': tripId,
      'trip': jsonable(trip),
      for (final s in sections) s: await _safe(r.list('$t/$s')),
      'notes': [
        ...await _safe(r.list('$t/notes', where: [('visibility', 'shared')])),
        ...await _safe(
          r.list(
            '$t/notes',
            where: [('visibility', 'private'), ('createdByUid', uid)],
          ),
        ),
      ],
      'checklists': [
        ...await _safe(
          r.list('$t/checklists', where: [('visibility', 'shared')]),
        ),
        ...await _safe(
          r.list(
            '$t/checklists',
            where: [('visibility', 'private'), ('createdByUid', uid)],
          ),
        ),
      ],
      'sharedExpenses': await _safe(
        r.list('$t/budgetSharedExpenses', contains: ('participantUids', uid)),
      ),
      'myPrivateExpenses': await _safe(r.list('$mine/expenses')),
      'myBudget': jsonable(
        await _maybe(r.doc('$mine/settings/personalBudget')),
      ),
      'myBudgetPlan': jsonable(
        await _maybe(r.doc('$mine/settings/personalPlan')),
      ),
      'groupBudgetPlan': jsonable(await _maybe(r.doc('$t/budgetPlans/group'))),
    };
  }

  /// Everything of [uid], ready for the file.
  static Future<Map<String, Object?>> collect(
    PersonalDataReader r,
    String uid, {
    DateTime? now,
  }) async {
    final trips = <Map<String, Object?>>[];
    for (final (tripId, trip) in await r.list(
      'trips',
      contains: ('memberUids', uid),
    )) {
      trips.add(await PersonalDataExport.trip(r, uid, tripId, trip));
    }
    return {
      'app': 'Amaterasu Trip',
      'format': 1,
      'exportedAt': (now ?? DateTime.now()).toUtc().toIso8601String(),
      'uid': uid,
      'profile': jsonable(await _maybe(r.doc('viaggiatori/$uid'))),
      'feedback': await _safe(
        r.list('feedback', where: [('createdByUid', uid)]),
      ),
      'trips': trips,
    };
  }

  static Future<Map<String, dynamic>?> _maybe(
    Future<Map<String, dynamic>?> read,
  ) async {
    try {
      return await read;
    } catch (_) {
      return null;
    }
  }

  /// The file text (indented, readable).
  static String text(Map<String, Object?> data) =>
      const JsonEncoder.withIndent('  ').convert(data);

  /// File name with the day, e.g. amaterasu-dati-2026-12-01.json.
  static String fileName(DateTime day) =>
      'amaterasu-dati-${day.year}-'
      '${day.month.toString().padLeft(2, '0')}-'
      '${day.day.toString().padLeft(2, '0')}.json';
}
