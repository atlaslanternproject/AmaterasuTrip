// Riga sotto l'intestazione della Mappa: la ricerca tra i posti già letti
// (blocco E) e, dal settimo giro (blocco B), il pulsante Filtri comune a
// sinistra come nelle altre pagine, invece dell'icona in alto.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/filters/amaterasu_filter_bar.dart';
import 'package:amaterasutrip/core/widgets/inputs/amaterasu_text_field.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripMapSearchRow extends StatelessWidget {
  const TripMapSearchRow({
    super.key,
    required this.activeFilters,
    required this.onFilters,
    required this.onClear,
    required this.onQuery,
  });

  final int activeFilters;
  final VoidCallback onFilters;
  final VoidCallback onClear;
  final ValueChanged<String> onQuery;

  @override
  Widget build(BuildContext context) {
    final search = AmaterasuTextField(
      key: const Key('map-search'),
      hintText: AppLocalizations.of(context)!.mapSearchHint,
      prefixIcon: Icons.search_rounded,
      onChanged: onQuery,
    );
    if (!amaterasuPiuFiltriEnabled) return search;
    return Row(
      children: [
        AmaterasuFilterBar(
          keyPrefix: 'itinerary',
          activeCount: activeFilters,
          onOpen: onFilters,
          onClear: onClear,
          padding: EdgeInsets.zero,
        ),
        const SizedBox(width: AmaterasuSpacing.sm),
        Expanded(child: search),
      ],
    );
  }
}
