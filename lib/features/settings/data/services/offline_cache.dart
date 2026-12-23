// Copia dei dati sul dispositivo (blocco F, Dati offline): sul web Firestore
// tiene ciò che si è letto anche dopo la chiusura della pagina. Si cancella
// all'uscita, con "Elimina cache" e all'avvio se nessuno è dentro.

import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/network/amaterasu_device.dart';

import 'offline_trips.dart';
import 'personal_data_export.dart';

abstract final class OfflineCache {
  static bool get enabled => kIsWeb && amaterasuOfflineEnabled;

  /// Called in main before any use of Firestore.
  static Future<void> configure() async {
    if (!enabled) return;
    try {
      FirebaseFirestore.instance.settings = const Settings(
        persistenceEnabled: true,
        cacheSizeBytes: 100 * 1024 * 1024,
        webPersistentTabManager: WebPersistentMultipleTabManager(),
      );
      final user = await FirebaseAuth.instance.authStateChanges().first;
      if (user == null) {
        // Nobody signed in: no copy left from someone else.
        await OfflineTrips.clear();
        await FirebaseFirestore.instance.clearPersistence();
        return;
      }
      unawaited(
        OfflineTrips.refillIfNeeded(
          FirestorePersonalDataReader(FirebaseFirestore.instance),
          user.uid,
        ),
      );
    } catch (_) {
      // The app works as before, online, without the copy.
    }
  }

  /// At sign-out and from "Elimina cache": erase the copy and reload the
  /// page (a stopped Firestore cannot be used again).
  static Future<void> erase({bool keepList = false}) async {
    if (!enabled) return;
    if (!keepList) await OfflineTrips.clear();
    try {
      await FirebaseFirestore.instance.terminate();
      await FirebaseFirestore.instance.clearPersistence();
    } catch (_) {
      // Another open tab keeps the copy: erased at the next start.
    }
    amaterasuReloadPage();
  }
}
