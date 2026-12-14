// Stili di testo dell'app (token del tema): 7 grandezze scelte tra quelle
// già usate nelle schermate. Senza colore: il colore si aggiunge dal ruolo
// (context.amaterasu). Per ora nessuna schermata è stata migrata.

import 'package:flutter/material.dart';

abstract final class AmaterasuText {
  /// Big page title (24).
  static const display = TextStyle(fontSize: 24, fontWeight: FontWeight.w600);

  /// Title of a card or dialog (20).
  static const title = TextStyle(fontSize: 20, fontWeight: FontWeight.w700);

  /// Section title (17, between the 16 and 18 used today).
  static const section = TextStyle(fontSize: 17, fontWeight: FontWeight.w700);

  /// Body text (14).
  static const body = TextStyle(fontSize: 14);

  /// Small body text (13).
  static const bodySmall = TextStyle(fontSize: 13);

  /// Labels, captions and codes (12).
  static const label = TextStyle(fontSize: 12);

  /// Big number of the dashboards (22).
  static const number = TextStyle(fontSize: 22, fontWeight: FontWeight.w700);
}
