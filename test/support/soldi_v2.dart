// Aiuto dei test per i soldi scritti (lancio 2.0.0): lo stesso importo si
// legge "12,50 EUR" con la grafica di prima e "12,50 €" con la 2.0.0
// (simbolo, migliaia, niente ",00", spazio che non va a capo). Ogni test
// scrive i DUE testi esatti: nessun controllo sui numeri si perde.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

/// The space that never breaks, before the symbol (2.0.0).
const nb = ' ';

/// [old] with the interface of before, [v2] with the 2.0.0 one.
String soldi(String old, String v2) => amaterasuFormattatoriEnabled ? v2 : old;
