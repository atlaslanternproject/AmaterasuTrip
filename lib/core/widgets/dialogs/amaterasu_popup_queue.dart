// Coda unica di ciò che si apre da solo (giro 11, B1): giro di benvenuto,
// Novità della versione, avviso di nuova versione. Uno alla volta, nel
// giusto ordine: il benvenuto per primo; gli altri aspettano che il
// benvenuto abbia deciso se mostrarsi (al massimo [welcomeWait]).

import 'dart:async';

import 'package:flutter/foundation.dart' show visibleForTesting;

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

class AmaterasuPopupQueue {
  AmaterasuPopupQueue._();

  /// How long the others wait for the welcome tour to decide.
  static const welcomeWait = Duration(seconds: 4);

  // Made on first use (so tests that start again get fresh ones in their
  // own zone).
  static Future<void>? _tail;
  static Completer<void>? _welcomeOrNull;
  static Completer<void> get _welcome =>
      _welcomeOrNull ??= Completer<void>();

  /// The welcome tour knows whether it shows: the others can queue.
  static void welcomeDecided() {
    if (!_welcome.isCompleted) _welcome.complete();
  }

  /// Runs [show] when nothing else is open; [show] completes when its popup
  /// closes. With [afterWelcome] it first waits for the welcome decision.
  static Future<T?> run<T>(
    Future<T> Function() show, {
    bool afterWelcome = true,
  }) async {
    if (afterWelcome && amaterasuGiroBenvenutoEnabled) {
      await _welcome.future.timeout(welcomeWait, onTimeout: () {});
    }
    final previous = _tail ?? Future<void>.value();
    final done = Completer<void>();
    _tail = done.future;
    try {
      await previous;
      return await show();
    } finally {
      done.complete();
    }
  }

  /// Lets tests start again.
  @visibleForTesting
  static void reset() {
    _tail = null;
    _welcomeOrNull = null;
  }
}
