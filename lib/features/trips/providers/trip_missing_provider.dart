// Nono giro, blocco B (G17): un viaggio che non esiste più (cancellato) o
// che non si può aprire (nessun permesso). Conta solo la risposta del
// server: la copia sul dispositivo può non avere ancora un viaggio vero.
// Un problema di rete non vuol dire "non esiste": in quel caso resta tutto
// come prima.

import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

typedef TripDocState = ({bool exists, bool fromCache});

/// True when the server says the trip is gone, or refuses it.
Stream<bool> tripMissingFrom(Stream<TripDocState> docs) => docs.transform(
  StreamTransformer<TripDocState, bool>.fromHandlers(
    handleData: (d, sink) => sink.add(!d.exists && !d.fromCache),
    handleError: (Object e, StackTrace _, EventSink<bool> sink) =>
        sink.add(e is FirebaseException && e.code == 'permission-denied'),
  ),
);

/// The trip document as the server and the device copy see it.
final tripDocStateProvider = Provider.family<Stream<TripDocState>, String>((
  ref,
  tripId,
) {
  try {
    return FirebaseFirestore.instance
        .collection('trips')
        .doc(tripId)
        .snapshots(includeMetadataChanges: true)
        .map((d) => (exists: d.exists, fromCache: d.metadata.isFromCache));
  } catch (_) {
    // Without Firebase (some tests): never "missing".
    return const Stream.empty();
  }
});

final tripMissingProvider = StreamProvider.autoDispose.family<bool, String>(
  (ref, tripId) => tripMissingFrom(ref.watch(tripDocStateProvider(tripId))),
);
