// Nome mostrato nelle scadenze della Home del viaggio (sesto giro, blocco
// F): un nome scritto tutto in MAIUSCOLO si legge con le iniziali
// maiuscole. Dal settimo giro la regola sta nel nucleo
// (amaterasuDisplayName), uguale per gli hotel in tutte le pagine.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/format/amaterasu_display_name.dart';

String tripHomeDisplayName(
  String name, {
  bool soften = amaterasuAncoraDaFareEnabled,
}) => amaterasuDisplayName(name, soften: soften);
