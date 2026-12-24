// Regola unica dei nuovi tentativi automatici dei provider (correzione
// 2.1.1). Riverpod 3 di serie riprova 10 volte ogni errore: così un link
// sbagliato consumava i tentativi del server. Qui si riprova solo quando
// manca la rete, al massimo 3 volte; mai per "non trovato", "non permesso"...

import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:http/http.dart' as http;

/// Automatic retries allowed for a network error.
const int amaterasuMaxRetries = 3;

/// Firebase codes that mean "no connection", not "the server said no".
const Set<String> amaterasuNetworkErrorCodes = {
  'unavailable',
  'deadline-exceeded',
  'network-request-failed',
};

/// True when [error] is a missing or slow connection.
bool amaterasuIsNetworkError(Object error) {
  if (error is FirebaseException) {
    return amaterasuNetworkErrorCodes.contains(error.code);
  }
  return error is http.ClientException || error is TimeoutException;
}

/// Retry rule for ProviderScope: null = do not retry.
Duration? amaterasuRetry(int retryCount, Object error) {
  if (retryCount >= amaterasuMaxRetries) return null;
  if (!amaterasuIsNetworkError(error)) return null;
  return Duration(milliseconds: 500 * (1 << retryCount));
}
