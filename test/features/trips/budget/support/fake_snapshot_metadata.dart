// Finto dei "metadati" di una lettura Firestore per i test: dice se la
// risposta arriva dal server o dalla copia sul dispositivo. Di serie e' una
// risposta del server, come quella che budgetFreshSnapshot aspetta.

import 'package:cloud_firestore/cloud_firestore.dart';

class FakeSnapshotMetadata implements SnapshotMetadata {
  const FakeSnapshotMetadata({this.isFromCache = false});

  @override
  final bool isFromCache;

  @override
  bool get hasPendingWrites => false;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
