// Card in righe da 1, 2 o 3 dentro una pagina che scorre (passo 5c del
// 15/12/2026): il numero di colonne viene da AmaterasuLayout.cardColumns e
// le righe restano centrate e larghe al massimo wideMaxWidth. Con [enabled]
// spento (amaterasuCardGridEnabled) o in una colonna sola mostra [list],
// l'elenco di oggi.

import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class AmaterasuCardGridSliver extends StatelessWidget {
  const AmaterasuCardGridSliver({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    required this.list,
    this.spacing = AmaterasuSpacing.md,
    this.enabled = amaterasuCardGridEnabled,
    this.alignStart = false,
  });

  /// Nono giro, blocco D: rows on the left, under the title (Viaggi).
  final bool alignStart;

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;

  /// The sliver of today (one card per row).
  final Widget list;
  final double spacing;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    if (!enabled) return list;
    return SliverLayoutBuilder(
      builder: (context, box) {
        final width = math.min(
          box.crossAxisExtent,
          AmaterasuLayout.wideMaxWidth,
        );
        // Ottavo giro, blocco E: cards at least 360 px wide.
        final columns = amaterasuCardStretteEnabled
            ? AmaterasuLayout.cardColumnsMin(width, gap: spacing)
            : AmaterasuLayout.cardColumns(width);
        if (columns == 1) return list;
        return SliverList.separated(
          itemCount: (itemCount / columns).ceil(),
          separatorBuilder: (_, _) => SizedBox(height: spacing),
          itemBuilder: (context, row) => Align(
            alignment: alignStart ? Alignment.centerLeft : Alignment.center,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AmaterasuLayout.wideMaxWidth,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var c = 0; c < columns; c++) ...[
                    if (c > 0) SizedBox(width: spacing),
                    Expanded(
                      child: row * columns + c < itemCount
                          ? itemBuilder(context, row * columns + c)
                          : const SizedBox.shrink(),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
