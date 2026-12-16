// Azioni di Dati offline (blocco F) in un solo provider, così i test le
// sostituiscono: elenco, scarica, togli, elimina tutto, spazio occupato.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/network/amaterasu_device.dart';
import 'package:amaterasutrip/features/auth/providers/auth_provider.dart';

import 'offline_cache.dart';
import 'offline_trips.dart';
import 'personal_data_export.dart';

class OfflineTripsActions {
  const OfflineTripsActions(this._uid);

  final String? Function() _uid;

  Future<Map<String, OfflineTrip>> load() => OfflineTrips.load();

  Future<OfflineTrip> download(String tripId) {
    final uid = _uid();
    if (uid == null) throw StateError('signed-out');
    return OfflineTrips.download(
      FirestorePersonalDataReader(FirebaseFirestore.instance),
      uid,
      tripId,
    );
  }

  /// Erases the whole copy and reloads; the other trips come back after.
  Future<void> remove(String tripId) async {
    await OfflineTrips.remove(tripId);
    await OfflineCache.erase(keepList: true);
  }

  Future<void> eraseAll() => OfflineCache.erase();

  Future<int?> storageUsed() => amaterasuStorageUsed();
}

final offlineTripsActionsProvider = Provider<OfflineTripsActions>((ref) {
  final auth = ref.watch(firebaseAuthProvider);
  return OfflineTripsActions(() => auth.currentUser?.uid);
});
