// Barra sopra l'elenco degli alloggi: usa la barra dei filtri condivisa
// (pulsante "Filtri" con il numero di filtri attivi, ordine scelto e
// "Azzera filtri"), con lo stesso comportamento di prima.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/filters/amaterasu_filter_bar.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stays_filter.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripStaysFilterBar extends StatelessWidget {
  const TripStaysFilterBar({
    super.key,
    required this.filter,
    required this.shown,
    required this.total,
    required this.onOpen,
    required this.onClear,
    this.padding,
  });

  final TripStaysFilter filter;
  final int shown;
  final int total;
  final VoidCallback onOpen;
  final VoidCallback onClear;

  /// Settimo giro, blocco A: none when it shares the row with the view.
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AmaterasuFilterBar(
      keyPrefix: 'stays',
      activeCount: filter.activeCount,
      shown: shown,
      total: total,
      onOpen: onOpen,
      onClear: onClear,
      padding:
          padding ??
          const EdgeInsets.fromLTRB(
            AmaterasuSpacing.md,
            0,
            AmaterasuSpacing.md,
            AmaterasuSpacing.legacy10,
          ),
      // Ottavo giro, blocco H: the order is already in Filtri.
      sortLabel: amaterasuUnaVoltaEnabled
          ? null
          : filter.sort == TripStaysSort.checkInAsc
          ? l10n.staysSortAsc
          : l10n.staysSortDesc,
    );
  }
}
