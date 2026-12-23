// "Posso farlo?" per una azione della tabella dei permessi (giro 11, G,
// 2.1.0): nasconde Aggiungi, Modifica ed Elimina a chi è in Solo lettura,
// invece di mostrare un errore. Mentre il ruolo si carica vale sì: il
// controllo vero lo fanno comunque regole e functions.

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import '../domain/access/trip_permission_table.dart';
import 'trip_provider.dart';

final tripCanProvider = Provider.family<bool, (String, TripAction)>((ref, key) {
  // Without the roles nothing changes and nothing more is read.
  if (!amaterasuRuoliEnabled) return true;
  final access = ref.watch(tripAccessProvider(key.$1));
  return access == null || access.canDo(key.$2);
});
