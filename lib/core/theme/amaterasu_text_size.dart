// Grandezze del testo (token del tema) come numeri, per i fontSize dentro
// gli stili scritti nei file. La scala è quella di AmaterasuText; le
// grandezze "legacy" sono quelle fuori scala usate oggi: spente restano
// identiche, col tema nuovo (amaterasuNewThemeEnabled) vanno alla più vicina.

import '../config/amaterasu_flags.dart';

abstract final class AmaterasuTextSize {
  static const label = 12.0;
  static const bodySmall = 13.0;
  static const body = 14.0;
  static const section = 17.0;
  static const title = 20.0;
  static const number = 22.0;
  static const display = 24.0;

  // Fuori scala (oggi -> col tema nuovo).
  static const legacy9 = amaterasuNewThemeEnabled ? label : 9.0;
  static const legacy10 = amaterasuNewThemeEnabled ? label : 10.0;
  static const legacy11 = amaterasuNewThemeEnabled ? label : 11.0;
  static const legacy11_5 = amaterasuNewThemeEnabled ? label : 11.5;
  static const legacy12_5 = amaterasuNewThemeEnabled ? bodySmall : 12.5;
  static const legacy14_5 = amaterasuNewThemeEnabled ? body : 14.5;
  static const legacy15 = amaterasuNewThemeEnabled ? body : 15.0;
  static const legacy16 = amaterasuNewThemeEnabled ? section : 16.0;
  static const legacy18 = amaterasuNewThemeEnabled ? section : 18.0;
  static const legacy19 = amaterasuNewThemeEnabled ? title : 19.0;
  static const legacy21 = amaterasuNewThemeEnabled ? title : 21.0;
  static const legacy25 = amaterasuNewThemeEnabled ? display : 25.0;
  static const legacy26 = amaterasuNewThemeEnabled ? display : 26.0;
  static const legacy28 = amaterasuNewThemeEnabled ? display : 28.0;
  static const legacy30 = amaterasuNewThemeEnabled ? display : 30.0;
  static const legacy32 = amaterasuNewThemeEnabled ? display : 32.0;
  static const legacy38 = amaterasuNewThemeEnabled ? display : 38.0;
}
