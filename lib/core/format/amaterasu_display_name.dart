// Nome mostrato a schermo (nato nelle scadenze del sesto giro, dal settimo
// giro per gli hotel ovunque): un nome tutto in MAIUSCOLO, copiato da una
// conferma (es. "HOTEL NIKKO HIMEJI"), si legge con le iniziali maiuscole.
// Solo come si mostra (le sigle di 2 lettere come "JR" restano): il dato no.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

/// Ottavo giro, blocco I: a name as shown in every section (the saved
/// name does not change).
String amaterasuShownName(String name) => amaterasuDisplayName(
  name,
  soften:
      amaterasuTitoliNomiEnabled ||
      amaterasuAncoraVeriEnabled ||
      amaterasuTestiLancioEnabled,
  mixed: amaterasuAncoraVeriEnabled || amaterasuTestiLancioEnabled,
);

final _word = RegExp(r'[A-Za-zÀ-ÿ]+');

bool _onlyCodes(String name) =>
    _word.allMatches(name).every((m) => m[0]!.length == 3);

String amaterasuDisplayName(
  String name, {
  required bool soften,
  bool mixed = false,
}) {
  final hasLower = name.toUpperCase() != name.toLowerCase();
  if (soften && mixed && hasLower && name != name.toUpperCase()) {
    // "HUNTERS BAR in Akihabara TOKYO" -> "Hunters BAR in Akihabara Tokyo":
    // long words in capitals only (short ones may be codes like JAL).
    return name
        .split(' ')
        .map(
          (w) => w.length >= 4 && w == w.toUpperCase() && w != w.toLowerCase()
              ? w[0] + w.substring(1).toLowerCase()
              : w,
        )
        .join(' ');
  }
  if (!soften || !hasLower || name != name.toUpperCase()) return name;
  // Giro 20 (punto 44): only airport codes ("LIS → VCE") stay as they are.
  if (amaterasuDatiTestiEnabled && _onlyCodes(name)) return name;
  return name
      .split(' ')
      .map((w) => w.length <= 2 ? w : w[0] + w.substring(1).toLowerCase())
      .join(' ');
}
