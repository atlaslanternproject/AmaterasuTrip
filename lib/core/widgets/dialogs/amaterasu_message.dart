// Messaggio breve in basso (es. "Uscita non riuscita"): l'unico punto
// dell'app da cui si mostra una SnackBar, così l'aspetto resta uguale
// ovunque e si potrà cambiare in un solo posto.

import 'package:flutter/material.dart';

/// Shows a short message at the bottom of the current page.
void showAmaterasuMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

/// Same as [showAmaterasuMessage] with a messenger read before an await.
void showAmaterasuMessageOn(ScaffoldMessengerState messenger, String message) {
  messenger.showSnackBar(SnackBar(content: Text(message)));
}
