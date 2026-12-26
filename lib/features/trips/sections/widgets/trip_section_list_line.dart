// Riga sotto il nome nella vista "Elenco" (giro 16, punto 8): le parti
// separate da " · " si tengono intere finché ci stanno; se l'ultima (per
// esempio la città) non ci sta, si toglie insieme al suo puntino. Mai
// "Su… ·" o due puntini vicini. Lo stato resta sempre intero.

import 'package:flutter/widgets.dart';

/// The longest start of [text] (whole " · " parts) that fits in [room].
/// When even the first part does not fit, that part (it gets "…").
String tripSectionFitLine(
  String text,
  double room,
  TextStyle style,
  TextScaler scaler,
) {
  final parts = text
      .split(' · ')
      .map((p) => p.trim())
      .where((p) => p.isNotEmpty)
      .toList();
  if (parts.isEmpty) return '';
  for (var n = parts.length; n > 1; n--) {
    final line = parts.take(n).join(' · ');
    final painter = TextPainter(
      text: TextSpan(text: line, style: style),
      textScaler: scaler,
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout();
    final fits = painter.width <= room;
    painter.dispose();
    if (fits) return line;
  }
  return parts.first;
}
