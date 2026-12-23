// Raggi degli angoli arrotondati usati dall'app (token del tema). Scala
// v2: 8 / 12 / 16 / 20 / pillola; md 14 e lg 24 restano finché ci sono usi.
// I raggi "legacy" sono quelli fuori scala usati oggi: spenti restano
// identici, col tema nuovo (amaterasuNewThemeEnabled) vanno al più vicino.

import '../config/amaterasu_flags.dart';

class AmaterasuRadius {
  AmaterasuRadius._();
  static const sm = 8.0;

  /// Fields and small cards (12).
  static const sm2 = 12.0;
  static const md = 14.0;

  /// Cards (16).
  static const md2 = 16.0;

  /// Big cards and sheets (20).
  static const lg2 = 20.0;
  static const lg = 24.0;

  /// Fully rounded pills.
  static const pill = 999.0;

  // Fuori scala (oggi -> col tema nuovo).
  static const legacy3 = amaterasuNewThemeEnabled ? sm : 3.0;
  static const legacy6 = amaterasuNewThemeEnabled ? sm : 6.0;
  static const legacy10 = amaterasuNewThemeEnabled ? sm2 : 10.0;
  static const legacy11 = amaterasuNewThemeEnabled ? sm2 : 11.0;
  static const legacy13 = amaterasuNewThemeEnabled ? sm2 : 13.0;
  static const legacy15 = amaterasuNewThemeEnabled ? md2 : 15.0;
  static const legacy17 = amaterasuNewThemeEnabled ? md2 : 17.0;
  static const legacy18 = amaterasuNewThemeEnabled ? md2 : 18.0;
  static const legacy19 = amaterasuNewThemeEnabled ? lg2 : 19.0;
  static const legacy22 = amaterasuNewThemeEnabled ? lg2 : 22.0;
  static const legacy23 = amaterasuNewThemeEnabled ? lg : 23.0;
  static const legacy99 = amaterasuNewThemeEnabled ? pill : 99.0;
}
