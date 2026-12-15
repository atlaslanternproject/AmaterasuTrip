// Messaggio breve (es. "Uscita non riuscita"): l'unico punto dell'app da cui
// si mostra. Spento l'interruttore amaterasuToastMessagesEnabled è la barra
// in basso di oggi (SnackBar); acceso è l'avviso al centro (AmaterasuToast).

import 'package:flutter/material.dart';

import '../../config/amaterasu_flags.dart';
import '../feedback/amaterasu_toast.dart';

/// Shows a short message (bottom bar today, centred toast with the switch).
/// [replace] first closes the message on screen (the toast always does).
void showAmaterasuMessage(
  BuildContext context,
  String message, {
  bool replace = false,
}) {
  if (amaterasuToastMessagesEnabled) {
    showAmaterasuToast(context, message);
    return;
  }
  showAmaterasuMessageOn(
    ScaffoldMessenger.of(context),
    message,
    replace: replace,
  );
}

/// Same as [showAmaterasuMessage] with a messenger read before an await.
void showAmaterasuMessageOn(
  ScaffoldMessengerState messenger,
  String message, {
  bool replace = false,
}) {
  if (amaterasuToastMessagesEnabled) {
    if (messenger.mounted) showAmaterasuToast(messenger.context, message);
    return;
  }
  if (replace) messenger.hideCurrentSnackBar();
  messenger.showSnackBar(SnackBar(content: Text(message)));
}
