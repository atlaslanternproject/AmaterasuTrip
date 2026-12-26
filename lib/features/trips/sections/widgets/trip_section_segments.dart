// Controllo segmentato comune delle viste (stesso SegmentedButton della
// bucket list e delle sezioni) su una sola riga: con [compact] e poco
// spazio (telefono, testo grande) mostra solo le icone, con il nome come
// suggerimento. Giro 16 (punto 3): con [wordsFirst] prima toglie le icone
// e tiene le parole (Itinerario: Giorni / Linea / Mappa).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

class TripSectionSegments<T> extends StatelessWidget {
  const TripSectionSegments({
    super.key,
    required this.keyPrefix,
    required this.values,
    required this.labelOf,
    required this.iconOf,
    required this.selected,
    required this.onChanged,
    this.codeOf,
    this.compact = false,
    this.wordsFirst = false,
  });

  final String keyPrefix;
  final List<T> values;
  final String Function(T value) labelOf;
  final IconData Function(T value) iconOf;
  final String Function(T value)? codeOf;
  final T selected;
  final ValueChanged<T> onChanged;

  /// Icons only when the labels would not fit.
  final bool compact;

  /// Giro 16: without room, the words stay and the icons go first.
  final bool wordsFirst;

  /// Width each labelled segment needs, at the current text size.
  static double labelledWidth(BuildContext context) =>
      MediaQuery.textScalerOf(context).scale(14) * 9 + 48;

  /// Giro 11 (D1): the real width of the labelled control, from the text.
  double measuredWidth(BuildContext context, {bool icons = true}) {
    final style = Theme.of(context).textTheme.labelLarge;
    final scaler = MediaQuery.textScalerOf(context);
    var total = 0.0;
    for (final v in values) {
      final text = TextPainter(
        text: TextSpan(text: labelOf(v), style: style),
        textScaler: scaler,
        textDirection: TextDirection.ltr,
        maxLines: 1,
      )..layout();
      total += text.width + (icons ? scaler.scale(18) : 0) + _segmentRoom;
      text.dispose();
    }
    return total;
  }

  /// Padding, the space between icon and text and the border of a segment.
  static const _segmentRoom = 36.0;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final full = amaterasuFiltriRigaEnabled
          ? measuredWidth(context)
          : values.length * labelledWidth(context);
      final wordsOnly =
          wordsFirst &&
          box.maxWidth < full &&
          box.maxWidth >= measuredWidth(context, icons: false);
      final iconsOnly = compact && !wordsOnly && box.maxWidth < full;
      return SingleChildScrollView(
        key: Key('$keyPrefix-view'),
        scrollDirection: Axis.horizontal,
        child: SegmentedButton<T>(
          showSelectedIcon: !iconsOnly && !wordsOnly,
          segments: [
            for (final v in values)
              ButtonSegment(
                value: v,
                icon: wordsOnly
                    ? null
                    : Icon(
                        iconOf(v),
                        key: Key('$keyPrefix-view-${codeOf?.call(v) ?? v}'),
                      ),
                label: iconsOnly
                    ? null
                    : Text(
                        labelOf(v),
                        key: wordsOnly
                            ? Key('$keyPrefix-view-${codeOf?.call(v) ?? v}')
                            : null,
                      ),
                tooltip: labelOf(v),
              ),
          ],
          selected: {selected},
          onSelectionChanged: (s) => onChanged(s.first),
        ),
      );
    },
  );
}
