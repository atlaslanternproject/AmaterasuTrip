// Caricatore di Google Maps per il Web: legge la chiave da
// --dart-define GOOGLE_MAPS_WEB_API_KEY e avvia lo script JavaScript.
// Ricorda se il caricamento è fallito e se Google ha rifiutato la chiave
// (gm_authFailure), per il riquadro di errore della mappa.

import 'dart:js_interop';

import 'package:flutter/foundation.dart';

@JS('amaterasuLoadGoogleMaps')
external JSPromise<JSBoolean> _loadGoogleMaps(JSString apiKey);

@JS('amaterasuMapsAuthFailed')
external JSBoolean? get _authFailed;

/// 'maps-load' when the script did not load; null = no known problem.
final ValueNotifier<String?> googleMapsProblem = ValueNotifier(null);

/// True when Google refused the key for this address (referrer).
bool get googleMapsAuthFailed => _authFailed?.toDart ?? false;

Future<void> initializeGoogleMaps() async {
  const apiKey = String.fromEnvironment('GOOGLE_MAPS_WEB_API_KEY');

  final normalizedApiKey = apiKey.trim();

  if (normalizedApiKey.isEmpty) {
    googleMapsProblem.value = 'maps-load';
    throw StateError('Missing GOOGLE_MAPS_WEB_API_KEY for Flutter Web.');
  }

  try {
    await _loadGoogleMaps(normalizedApiKey.toJS).toDart;
    googleMapsProblem.value = null;
  } catch (_) {
    googleMapsProblem.value = 'maps-load';
    rethrow;
  }
}
