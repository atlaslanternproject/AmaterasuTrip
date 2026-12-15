// Messaggio breve (es. "Uscita non riuscita"): l'unico punto dell'app da cui
// si mostra. Spento l'interruttore amaterasuToastMessagesEnabled è la barra
// in basso di oggi (SnackBar); acceso è l'avviso al centro (AmaterasuToast).

import 'package:flutter/material.dart';

import '../../config/amaterasu_flags.dart';
import '../feedback/amaterasu_toast.dart';

/// Shows a short message (bottom bar today, centred toast with the switch).
void showAmaterasuMessage(BuildContext context, String message) {
  if (amaterasuToastMessagesEnabled) {
    showAmaterasuToast(context, message);
    return;
  }
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

/// Same as [showAmaterasuMessage] with a messenger read before an await.
void showAmaterasuMessageOn(ScaffoldMessengerState messenger, String message) {
  if (amaterasuToastMessagesEnabled) {
    if (messenger.mounted) showAmaterasuToast(messenger.context, message);
    return;
  }
  messenger.showSnackBar(SnackBar(content: Text(message)));
}
