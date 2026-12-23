// Selettore della vista di una sezione: il controllo segmentato comune
// (TripSectionSegments, stesso SegmentedButton della bucket list e degli
// alloggi) con Card, Elenco e Dettagli, scorrevole su schermo stretto. Con
// amaterasuSectionsV2Enabled solo Card ed Elenco (o il nome dato, es. Linea).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../models/trip_section_view.dart';
import 'trip_section_segments.dart';

class TripSectionViewSelector extends StatelessWidget {
  const TripSectionViewSelector({
    super.key,
    required this.keyPrefix,
    required this.view,
    required this.onChanged,
    this.listLabel,
    this.compact = false,
  });

  /// Giro 11 (D1): icons only when the names do not fit next to Filtri.
  final bool compact;

  /// Nome della seconda vista al posto di "Elenco" (Trasporti: Linea).
  final String? listLabel;

  final String keyPrefix;
  final TripSectionView view;
  final ValueChanged<TripSectionView> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return TripSectionSegments<TripSectionView>(
      keyPrefix: keyPrefix,
      compact: compact,
      values: amaterasuSectionsV2Enabled
          ? const [TripSectionView.cards, TripSectionView.list]
          : TripSectionView.values,
      codeOf: (v) => v.code,
      labelOf: (v) => switch (v) {
        TripSectionView.cards => l10n.sectionsViewCards,
        TripSectionView.list =>
          amaterasuSectionsV2Enabled && listLabel != null
              ? listLabel!
              : l10n.sectionsViewList,
        TripSectionView.details => l10n.sectionsViewDetails,
      },
      iconOf: (v) => switch (v) {
        TripSectionView.cards =>
          (amaterasuRoundedIconsEnabled
              ? Icons.grid_view_rounded
              : Icons.grid_view),
        TripSectionView.list =>
          (amaterasuRoundedIconsEnabled
              ? Icons.view_list_rounded
              : Icons.view_list),
        TripSectionView.details =>
          (amaterasuRoundedIconsEnabled
              ? Icons.table_rows_rounded
              : Icons.table_rows),
      },
      selected: view,
      onChanged: onChanged,
    );
  }
}
