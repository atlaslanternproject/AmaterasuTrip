// Barra di "I miei viaggi" (tavola Viaggi): i Filtri standard (pulsante con
// il numero e pannello comune) a sinistra, Card / Elenco a destra con il
// controllo segmentato delle sezioni.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/filters/amaterasu_filter_bar.dart';
import 'package:amaterasutrip/core/widgets/filters/amaterasu_filter_sheet.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_view.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_segments.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trips_v2_groups.dart';

class TripsV2Toolbar extends StatelessWidget {
  const TripsV2Toolbar({
    super.key,
    required this.show,
    required this.view,
    required this.onShow,
    required this.onView,
  });

  final TripsV2Group? show;
  final TripSectionView view;
  final ValueChanged<TripsV2Group?> onShow;
  final ValueChanged<TripSectionView> onView;

  void _open(BuildContext context, AppLocalizations l10n) {
    String label(TripsV2Group? g) => switch (g) {
      null => l10n.tripsFilterAll,
      TripsV2Group.now => l10n.tripsGroupNow,
      TripsV2Group.done => l10n.tripsCompleted,
      TripsV2Group.archive => l10n.tripsGroupArchive,
    };
    showAmaterasuFilterSheet<TripsV2Group?>(
      context,
      keyPrefix: 'trips',
      initial: show,
      onChanged: onShow,
      isActive: (g) => g != null,
      cleared: (_) => null,
      groupsOf: (current, update) => [
        AmaterasuFilterGroup(l10n.tripsFilterShow, [
          for (final g in <TripsV2Group?>[null, ...TripsV2Group.values])
            AmaterasuFilterOption(
              key: 'trips-filter-${g?.name ?? 'all'}',
              label: label(g),
              selected: current == g,
              onTap: () => update(g),
            ),
        ]),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AmaterasuSpacing.md),
      child: Row(
        children: [
          Expanded(
            child: AmaterasuFilterBar(
              keyPrefix: 'trips',
              activeCount: show == null ? 0 : 1,
              padding: EdgeInsets.zero,
              onOpen: () => _open(context, l10n),
              onClear: () => onShow(null),
            ),
          ),
          TripSectionSegments<TripSectionView>(
            keyPrefix: 'trips',
            values: const [TripSectionView.cards, TripSectionView.list],
            codeOf: (v) => v.code,
            labelOf: (v) => v == TripSectionView.cards
                ? l10n.sectionsViewCards
                : l10n.sectionsViewList,
            iconOf: (v) => v == TripSectionView.cards
                ? Icons.grid_view_rounded
                : Icons.view_list_rounded,
            selected: view,
            onChanged: onView,
          ),
        ],
      ),
    );
  }
}
