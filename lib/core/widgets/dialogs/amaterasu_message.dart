// Messaggio breve (es. "Uscita non riuscita"): l'unico punto dell'app da cui
// si mostra. Spento l'interruttore amaterasuToastMessagesEnabled è la barra
// in basso di oggi (SnackBar); acceso è l'avviso al centro (AmaterasuToast).
// Blocco I: azione facoltativa (es. "Copia", "Apri") in tutti e due.

import 'package:flutter/material.dart';

import '../../config/amaterasu_flags.dart';
import '../feedback/amaterasu_toast.dart';

/// Shows a short message (bottom bar today, centred toast with the switch).
/// [replace] first closes the message on screen (the toast always does).
void showAmaterasuMessage(
  BuildContext context,
  String message, {
  bool replace = false,
  String? actionLabel,
  VoidCallback? onAction,
}) {
  if (amaterasuToastMessagesEnabled) {
    showAmaterasuToast(
      context,
      message,
      actionLabel: actionLabel,
      onAction: onAction,
    );
    return;
  }
  showAmaterasuMessageOn(
    ScaffoldMessenger.of(context),
    message,
    replace: replace,
    actionLabel: actionLabel,
    onAction: onAction,
  );
}

/// Same as [showAmaterasuMessage] with a messenger read before an await.
void showAmaterasuMessageOn(
  ScaffoldMessengerState messenger,
  String message, {
  bool replace = false,
  String? actionLabel,
  VoidCallback? onAction,
}) {
  if (amaterasuToastMessagesEnabled) {
    if (messenger.mounted) {
      showAmaterasuToast(
        messenger.context,
        message,
        actionLabel: actionLabel,
        onAction: onAction,
      );
    }
    return;
  }
  if (replace) messenger.hideCurrentSnackBar();
  messenger.showSnackBar(
    SnackBar(
      content: Text(message),
      action: actionLabel != null && onAction != null
          ? SnackBarAction(label: actionLabel, onPressed: onAction)
          : null,
    ),
  );
}
