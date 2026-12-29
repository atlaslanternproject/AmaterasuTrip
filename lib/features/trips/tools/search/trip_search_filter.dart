// Cerca: la pillola "Filtri" comune al posto dei chip in riga (giro 20,
// S94). Il pannello dei filtri è quello di tutte le sezioni; si sceglie
// una sezione o "Tutte", con il numero dei risultati di ognuna.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/widgets/filters/amaterasu_filter_bar.dart';
import 'package:amaterasutrip/core/widgets/filters/amaterasu_filter_sheet.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_search_sources.dart';

class TripSearchFilter extends StatelessWidget {
  const TripSearchFilter({
    super.key,
    required this.counts,
    required this.selected,
    required this.onChanged,
  });

  final Map<TripSearchSection, int> counts;
  final TripSearchSection? selected;
  final ValueChanged<TripSearchSection?> onChanged;

  void _open(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    showAmaterasuFilterSheet<TripSearchSection?>(
      context,
      keyPrefix: 'search',
      initial: selected,
      onChanged: onChanged,
      isActive: (s) => s != null,
      cleared: (_) => null,
      groupsOf: (current, update) => [
        AmaterasuFilterGroup(l10n.searchFilterSection, [
          AmaterasuFilterOption(
            key: 'search-filter-all',
            label: l10n.searchFilterAll,
            selected: current == null,
            onTap: () => update(null),
          ),
          for (final s in TripSearchSection.values)
            if (counts.containsKey(s))
              AmaterasuFilterOption(
                key: 'search-filter-${s.name}',
                label: l10n.searchSectionCount(s.label(l10n), counts[s]!),
                icon: s.icon,
                selected: current == s,
                onTap: () => update(s),
              ),
        ]),
      ],
    );
  }

  @override
  Widget build(BuildContext context) => AmaterasuFilterBar(
    keyPrefix: 'search',
    activeCount: selected == null ? 0 : 1,
    padding: EdgeInsets.zero,
    onOpen: () => _open(context),
    onClear: () => onChanged(null),
  );
}
