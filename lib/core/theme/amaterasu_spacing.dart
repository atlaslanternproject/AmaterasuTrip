// Spaziature standard dell'app (token del tema): 4, 8, 12, 16, 24, 32, 48.
// sm2 (12) è lo spazio più usato nelle schermate. Gli spazi "legacy" sono
// quelli fuori scala usati oggi: spenti restano identici, col tema nuovo
// (amaterasuNewThemeEnabled) vanno al più vicino della scala.

import '../config/amaterasu_flags.dart';

class AmaterasuSpacing {
  AmaterasuSpacing._();
  static const xs = 4.0;
  static const sm = 8.0;
  static const sm2 = 12.0;
  static const md = 16.0;
  static const lg = 24.0;
  static const xl = 32.0;
  static const xxl = 48.0;

  // Fuori scala (oggi -> col tema nuovo).
  static const legacy2 = amaterasuNewThemeEnabled ? xs : 2.0;
  static const legacy3 = amaterasuNewThemeEnabled ? xs : 3.0;
  static const legacy5 = amaterasuNewThemeEnabled ? xs : 5.0;
  static const legacy6 = amaterasuNewThemeEnabled ? sm : 6.0;
  static const legacy7 = amaterasuNewThemeEnabled ? sm : 7.0;
  static const legacy10 = amaterasuNewThemeEnabled ? sm : 10.0;
  static const legacy14 = amaterasuNewThemeEnabled ? md : 14.0;
  static const legacy18 = amaterasuNewThemeEnabled ? md : 18.0;
  static const legacy20 = amaterasuNewThemeEnabled ? lg : 20.0;
  static const legacy22 = amaterasuNewThemeEnabled ? lg : 22.0;
  static const legacy28 = amaterasuNewThemeEnabled ? xl : 28.0;
  static const legacy30 = amaterasuNewThemeEnabled ? xl : 30.0;
  static const legacy36 = amaterasuNewThemeEnabled ? xl : 36.0;
  static const legacy40 = amaterasuNewThemeEnabled ? xxl : 40.0;
}
