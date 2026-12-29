// Ricordo della sera: quale pagina di diario di oggi aggiornare.
// Si aggiorna solo la pagina dell'utente di oggi se è ancora corta,
// altrimenti il pannello della sera ne crea una nuova.

import 'package:amaterasutrip/features/trips/memories/models/trip_memory.dart';

/// Caratteri del ricordo della sera.
const tripEveningMemoryMax = 500;

/// La pagina di oggi di [uid] da aggiornare (solo se corta), oppure null.
TripMemory? tripEveningMemoryOf(
  List<TripMemory> items,
  String uid,
  DateTime today,
) {
  for (final m in items) {
    final d = m.date;
    if (m.kind != TripMemoryKind.day || m.createdByUid != uid || d == null) {
      continue;
    }
    if (d.year != today.year || d.month != today.month || d.day != today.day) {
      continue;
    }
    if ((m.text ?? '').length <= tripEveningMemoryMax) return m;
  }
  return null;
}
