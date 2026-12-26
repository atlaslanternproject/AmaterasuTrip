// Spaziature standard dell'app (token del tema): 4, 8, 12, 16, 24, 32, 48.
// Un guardiano (spacing_scale_test) vieta i numeri scritti a mano negli
// spazi (EdgeInsets, SizedBox di solo spazio) fuori da lib/core/theme.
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

  /// Gap between two cards, the same down and across (giro 17: 12).
  static const cardGap = sm2;

  /// Room above the bottom bar for cards floating at the bottom (88 today).
  static const aboveBottomBar = 88.0;

  /// Side margin of the pages that still used 24 (Altro): 16 like every
  /// other page with amaterasuMarginiEnabled (settimo giro, blocco C).
  static const pageEdge = amaterasuMarginiEnabled ? md : legacy20;

  // Fuori scala (oggi -> col tema nuovo).
  static const legacy1 = amaterasuNewThemeEnabled ? xs : 1.0;
  static const legacy2 = amaterasuNewThemeEnabled ? xs : 2.0;
  static const legacy3 = amaterasuNewThemeEnabled ? xs : 3.0;
  static const legacy5 = amaterasuNewThemeEnabled ? xs : 5.0;
  static const legacy6 = amaterasuNewThemeEnabled ? sm : 6.0;
  static const legacy7 = amaterasuNewThemeEnabled ? sm : 7.0;
  static const legacy9 = amaterasuNewThemeEnabled ? sm : 9.0;
  static const legacy10 = amaterasuNewThemeEnabled ? sm : 10.0;
  static const legacy11 = amaterasuNewThemeEnabled ? sm2 : 11.0;
  static const legacy13 = amaterasuNewThemeEnabled ? sm2 : 13.0;
  static const legacy14 = amaterasuNewThemeEnabled ? md : 14.0;
  static const legacy15 = amaterasuNewThemeEnabled ? md : 15.0;
  static const legacy17 = amaterasuNewThemeEnabled ? md : 17.0;
  static const legacy18 = amaterasuNewThemeEnabled ? md : 18.0;
  static const legacy20 = amaterasuNewThemeEnabled ? lg : 20.0;
  static const legacy22 = amaterasuNewThemeEnabled ? lg : 22.0;
  static const legacy26 = amaterasuNewThemeEnabled ? lg : 26.0;
  static const legacy28 = amaterasuNewThemeEnabled ? xl : 28.0;
  static const legacy30 = amaterasuNewThemeEnabled ? xl : 30.0;
  static const legacy34 = amaterasuNewThemeEnabled ? xl : 34.0;
  static const legacy36 = amaterasuNewThemeEnabled ? xl : 36.0;
  static const legacy40 = amaterasuNewThemeEnabled ? xxl : 40.0;
  static const legacy54 = amaterasuNewThemeEnabled ? xxl : 54.0;
}
