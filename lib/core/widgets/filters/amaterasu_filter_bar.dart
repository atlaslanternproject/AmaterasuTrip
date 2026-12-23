// Barra dei filtri condivisa (nata negli alloggi): pulsante "Filtri" con il
// numero di filtri attivi, ordine scelto, quanti elementi si vedono e
// "Azzera filtri". Uguale in tutte le sezioni.
// Giro 11 (D1): solo la pillola "Filtri · 2"; ordine, conteggio e Azzera
// stanno nel pannello, così la riga non va mai a capo.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class AmaterasuFilterBar extends StatelessWidget {
  const AmaterasuFilterBar({
    super.key,
    required this.keyPrefix,
    required this.activeCount,
    this.shown,
    this.total,
    required this.onOpen,
    required this.onClear,
    this.sortLabel,
    this.padding = const EdgeInsets.fromLTRB(
      AmaterasuSpacing.md,
      0,
      AmaterasuSpacing.md,
      AmaterasuSpacing.legacy10,
    ),
  });

  final String keyPrefix;
  final int activeCount;
  final int? shown;
  final int? total;
  final VoidCallback onOpen;
  final VoidCallback onClear;

  /// Chosen order, shown next to the button.
  final String? sortLabel;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final active = activeCount > 0;
    // Giro 11 (D1): the order is chosen only in the panel.
    final sort = amaterasuFiltriRigaEnabled ? null : sortLabel;
    final dot = amaterasuFiltriRigaEnabled;
    return Padding(
      padding: padding,
      child: Wrap(
        spacing: 8,
        runSpacing: 6,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          OutlinedButton.icon(
            key: Key('$keyPrefix-filters'),
            onPressed: onOpen,
            style: OutlinedButton.styleFrom(
              foregroundColor: active
                  ? AmaterasuColors.accentGold
                  : AmaterasuColors.textPrimary,
              backgroundColor: active
                  ? AmaterasuColors.accentBudget.withValues(alpha: 0.16)
                  : null,
              side: BorderSide(
                color: active
                    ? AmaterasuColors.accentBudget
                    : AmaterasuColors.borderStrong,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AmaterasuRadius.md),
              ),
            ),
            icon: const Icon(Icons.tune_rounded, size: 18),
            label: Text(
              !active
                  ? l10n.filtersTitle
                  : dot
                  ? l10n.filtersActiveDot(activeCount)
                  : l10n.filtersActive(activeCount),
            ),
          ),
          // P38: the order is a button with its icon (it opens the same
          // popup), not a grey label.
          if (sort != null && amaterasuPiccoliEnabled)
            TextButton.icon(
              key: Key('$keyPrefix-sort'),
              onPressed: onOpen,
              icon: const Icon(Icons.swap_vert_rounded, size: 18),
              label: Text(sort),
            )
          else if (sort != null)
            Text(
              sort,
              style: const TextStyle(
                color: AmaterasuColors.textMuted,
                fontSize: AmaterasuTextSize.label,
              ),
            ),
          if (active && !dot) ...[
            if (shown != null && total != null)
              Text(
                l10n.filtersShown(shown!, total!),
                key: Key('$keyPrefix-filters-count'),
                style: const TextStyle(
                  color: AmaterasuColors.textSecondary,
                  fontSize: AmaterasuTextSize.label,
                ),
              ),
            TextButton(
              key: Key('$keyPrefix-filters-clear'),
              onPressed: onClear,
              child: Text(l10n.filtersClear),
            ),
          ],
        ],
      ),
    );
  }
}
