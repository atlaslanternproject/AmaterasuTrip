// Lancio 2.0.0: il "messaggero" dei messaggi brevi (ScaffoldMessenger) sta
// SOPRA il Navigator, dove non c'e' un Overlay: l'avviso al centro non
// compariva. Qui si cerca il primo Overlay sotto (quello del Navigator).

import 'package:flutter/widgets.dart';

/// The first [OverlayState] below [context] (the root Navigator's one when
/// [context] is above the Navigator, like a ScaffoldMessenger).
OverlayState? amaterasuOverlayBelow(BuildContext context) {
  OverlayState? found;
  void visit(Element element) {
    if (found != null) return;
    if (element is StatefulElement && element.state is OverlayState) {
      found = element.state as OverlayState;
      return;
    }
    element.visitChildren(visit);
  }

  context.visitChildElements(visit);
  return found;
}
