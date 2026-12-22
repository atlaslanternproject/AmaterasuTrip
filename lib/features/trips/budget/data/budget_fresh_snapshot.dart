// Nono giro, blocco A (G14, G15): le letture "una volta" delle spese (Home,
// Statistiche) prendono la risposta del server, non la copia offline sul
// dispositivo, che non ha ancora la spesa appena creata. Senza rete, dopo
// un'attesa breve, resta la copia: l'app funziona come prima.

import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';

/// The first snapshot of [snapshots] that comes from the server; after
/// [wait] (offline) the last one received, as before.
Future<QuerySnapshot<T>> budgetFreshSnapshot<T>(
  Stream<QuerySnapshot<T>> snapshots, {
  Duration wait = const Duration(seconds: 4),
}) {
  final done = Completer<QuerySnapshot<T>>();
  QuerySnapshot<T>? last;
  late final StreamSubscription<QuerySnapshot<T>> sub;
  Timer? timer;
  void finish(QuerySnapshot<T> value) {
    if (done.isCompleted) return;
    timer?.cancel();
    unawaited(sub.cancel());
    done.complete(value);
  }

  sub = snapshots.listen(
    (s) {
      last = s;
      if (!s.metadata.isFromCache) finish(s);
    },
    onError: (Object e, StackTrace st) {
      if (done.isCompleted) return;
      timer?.cancel();
      done.completeError(e, st);
    },
    onDone: () {
      if (done.isCompleted) return;
      final value = last;
      value == null
          ? done.completeError(StateError('no snapshot'))
          : finish(value);
    },
  );
  timer = Timer(wait, () {
    final value = last;
    if (value != null) finish(value);
  });
  return done.future;
}
