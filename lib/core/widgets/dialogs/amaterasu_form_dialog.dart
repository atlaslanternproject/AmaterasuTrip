// Finestra con titolo, contenuto e pulsanti (blocco I): l'unico punto da cui
// le pagine aprono una finestra di questo tipo, così l'aspetto si cambia in
// un posto solo. Oggi disegna la stessa AlertDialog che ogni pagina scriveva
// a mano: colore, forma e pulsanti restano quelli scelti da chi la apre.

import 'package:flutter/material.dart';

/// Opens a dialog with [title], [content] and [actions]; every builder gets
/// the dialog context (to close it with Navigator.pop).
Future<T?> showAmaterasuFormDialog<T>(
  BuildContext context, {
  required Widget Function(BuildContext dialogContext) title,
  required Widget Function(BuildContext dialogContext) content,
  required List<Widget> Function(BuildContext dialogContext) actions,
  Key? key,
  Color? backgroundColor,
  ShapeBorder? shape,
  bool barrierDismissible = true,
}) => showDialog<T>(
  context: context,
  barrierDismissible: barrierDismissible,
  builder: (dialogContext) => AlertDialog(
    key: key,
    backgroundColor: backgroundColor,
    shape: shape,
    title: title(dialogContext),
    content: content(dialogContext),
    actions: actions(dialogContext),
  ),
);
