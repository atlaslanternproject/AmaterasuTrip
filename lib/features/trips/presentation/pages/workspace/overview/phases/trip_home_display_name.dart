// Nome mostrato nelle scadenze della Home del viaggio (sesto giro, blocco
// F): un nome scritto tutto in MAIUSCOLO (copiato da una conferma, es.
// "HOTEL NIKKO HIMEJI") si legge con le iniziali maiuscole. Solo come si
// mostra (sigle di 2 lettere come "JR" restano): il dato non cambia.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

String tripHomeDisplayName(
  String name, {
  bool soften = amaterasuAncoraDaFareEnabled,
}) {
  final hasLower = name.toUpperCase() != name.toLowerCase();
  if (!soften || !hasLower || name != name.toUpperCase()) return name;
  return name
      .split(' ')
      .map((w) => w.length <= 2 ? w : w[0] + w.substring(1).toLowerCase())
      .join(' ');
}
