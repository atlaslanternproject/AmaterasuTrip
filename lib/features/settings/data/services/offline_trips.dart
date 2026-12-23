// Viaggi scaricati sul dispositivo (blocco F, Dati offline): l'elenco sta
// nelle preferenze del browser; "Scarica" legge il viaggio come l'export
// dei propri dati, così Firestore lo tiene nella sua copia locale.

import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'personal_data_export.dart';

class OfflineTrip {
  const OfflineTrip({required this.bytes, required this.at});

  /// Size of what was read (JSON), an estimate of the copy.
  final int bytes;
  final DateTime at;
}

abstract final class OfflineTrips {
  static const _key = 'amaterasu.offlineTrips';
  static const _refill = 'amaterasu.offlineRefill';

  static Future<Map<String, OfflineTrip>> load() async {
    final raw = (await SharedPreferences.getInstance()).getString(_key);
    if (raw == null) return {};
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return {
        for (final e in map.entries)
          e.key: OfflineTrip(
            bytes: (e.value['bytes'] as num).toInt(),
            at: DateTime.parse(e.value['at'] as String),
          ),
      };
    } catch (_) {
      return {};
    }
  }

  static Future<void> _save(Map<String, OfflineTrip> trips) async {
    await (await SharedPreferences.getInstance()).setString(
      _key,
      jsonEncode({
        for (final e in trips.entries)
          e.key: {'bytes': e.value.bytes, 'at': e.value.at.toIso8601String()},
      }),
    );
  }

  /// Reads the trip once (one read per document) and lists it.
  static Future<OfflineTrip> download(
    PersonalDataReader r,
    String uid,
    String tripId, {
    DateTime? now,
  }) async {
    final trip = await r.doc('trips/$tripId') ?? const <String, dynamic>{};
    final data = await PersonalDataExport.trip(r, uid, tripId, trip);
    final item = OfflineTrip(
      bytes: utf8.encode(jsonEncode(data)).length,
      at: now ?? DateTime.now(),
    );
    await _save({...await load(), tripId: item});
    return item;
  }

  /// Takes [tripId] off the list; the others are read again after the
  /// copy is erased (Firestore cannot erase a single trip).
  static Future<void> remove(String tripId) async {
    final rest = {...await load()}..remove(tripId);
    await _save(rest);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_refill, rest.isNotEmpty);
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
    await prefs.remove(_refill);
  }

  /// After a removal: downloads again the trips still on the list.
  static Future<void> refillIfNeeded(PersonalDataReader r, String uid) async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_refill) != true) return;
    await prefs.remove(_refill);
    for (final id in (await load()).keys) {
      try {
        await download(r, uid, id);
      } catch (_) {
        // Stays on the list; the next "Scarica" reads it again.
      }
    }
  }
}
