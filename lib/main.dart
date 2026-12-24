// Avvio dell'app: inizializza Firebase (o gli emulatori nella variante
// di test locale), App Check, Google Maps e lancia l'app.

import 'package:flutter/foundation.dart'
    show kDebugMode, kIsWeb, defaultTargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart' show SemanticsBinding;
import 'package:flutter/services.dart' show appFlavor;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'app/app.dart';
import 'firebase_options.dart';
import 'core/security/firebase_app_check_bootstrap.dart';

import 'core/maps/google_maps_loader.dart';
import 'dart:async';
import 'core/config/amaterasu_flags.dart';
import 'core/providers/amaterasu_retry.dart';
import 'features/settings/data/services/offline_cache.dart';

const bool _localFirebaseTest = bool.fromEnvironment(
  'AMATERASU_LOCAL_TEST',
  defaultValue: false,
);

const FirebaseOptions _localFirebaseOptions = FirebaseOptions(
  apiKey: 'AIzaSy000000000000000000000000000000000',
  appId: '1:123456789000:android:0123456789abcdef',
  messagingSenderId: '123456789000',
  projectId: 'demo-amaterasu-security',
);

Future<void> _configureFirebase() async {
  if ((appFlavor == 'localtest') != _localFirebaseTest) {
    throw StateError('Android flavor and Firebase TEST mode do not match.');
  }

  if (!_localFirebaseTest) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    return;
  }

  if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
    throw StateError('Firebase TEST is supported only on Android.');
  }

  await Firebase.initializeApp(options: _localFirebaseOptions);

  final options = Firebase.app().options;

  if (options.projectId != 'demo-amaterasu-security' ||
      options.appId != '1:123456789000:android:0123456789abcdef') {
    throw StateError('Firebase TEST project mismatch.');
  }

  await FirebaseAuth.instance.useAuthEmulator('127.0.0.1', 19099);

  FirebaseFirestore.instance.useFirestoreEmulator('127.0.0.1', 18080);

  FirebaseFunctions.instanceFor(
    region: 'europe-west1',
  ).useFunctionsEmulator('127.0.0.1', 15001);

  debugPrint('AMATERASU TEST: Firebase demo emulators configured.');
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Quinto giro (blocco B): semantics on from the start. On phones the web
  // engine could use the first tap to switch it on ("primo tocco a vuoto");
  // it also gives screen readers the labels of the buttons.
  if (kIsWeb && amaterasuBugPrivacyEnabled) {
    SemanticsBinding.instance.ensureSemantics();
  }
  await _configureFirebase();
  await AmaterasuAppCheckBootstrap.initialize(
    localFirebaseTest: _localFirebaseTest,
  );
  // Copia dei dati sul dispositivo (blocco F): prima di ogni uso di Firestore.
  if (!_localFirebaseTest) await OfflineCache.configure();
  if (!_localFirebaseTest) {
    // AMATERASU_WEB_MAPS_NONBLOCKING_V1
    // Maps must never block the initial Flutter screen.
    if (kIsWeb) {
      unawaited(
        initializeGoogleMaps().catchError((
          Object error,
          StackTrace stackTrace,
        ) {
          debugPrint('Google Maps initialization failed: $error');
          debugPrintStack(stackTrace: stackTrace);
        }),
      );
    } else {
      await initializeGoogleMaps();
    }
  }
  if (kDebugMode) debugPrint("START USER: ${FirebaseAuth.instance.currentUser?.email}");
  // Correzione 2.1.1: si riprova da soli solo quando manca la rete.
  runApp(
    const ProviderScope(retry: amaterasuRetry, child: AmaterasuTripApp()),
  );
}
