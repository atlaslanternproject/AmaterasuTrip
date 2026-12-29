// Pagina Itinerario: la riga comune dei filtri con la pillola "Filtri" a
// sinistra e Giorni / Linea / Mappa a destra, sulla stessa riga come nella
// Bucket list (giro 16, punto 3: AmaterasuFitRow). Senza spazio il
// selettore toglie prima le icone; mai a capo a 360 px.

part of 'trip_itinerary_screen.dart';

extension _ItineraryScreenTabs on _State {
  List<Widget> _tabsAndFilters(
    AppLocalizations l10n,
    TripItineraryView view,
    TripItineraryFilters filters,
    Map<String, String> names,
    List<DateTime> days,
  ) {
    Widget bar({EdgeInsets? padding}) => AmaterasuFilterBar(
      keyPrefix: 'itinerary',
      activeCount: filters.count,
      padding: padding ?? EdgeInsets.zero,
      onOpen: () => showTripItineraryFilters(
        context,
        filters: _filters,
        names: names,
        days: view == TripItineraryView.map ? days : const [],
        onChanged: _setFilters,
      ),
      onClear: () => _setFilters(const TripItineraryFilters()),
    );
    if (!amaterasuFiltriRigaEnabled) {
      return [
        _tabs(l10n, view),
        bar(
          padding: const EdgeInsets.fromLTRB(
            AmaterasuSpacing.md,
            0,
            AmaterasuSpacing.md,
            AmaterasuSpacing.legacy10,
          ),
        ),
      ];
    }
    return [
      Padding(
        padding: const EdgeInsets.fromLTRB(
          AmaterasuSpacing.md,
          0,
          AmaterasuSpacing.md,
          AmaterasuSpacing.legacy10,
        ),
        child: AmaterasuFitRow(
          squeezeEnd: true,
          gap: AmaterasuSpacing.sm,
          start: bar(),
          end: _segments(l10n, view),
        ),
      ),
    ];
  }

  Widget _segments(AppLocalizations l10n, TripItineraryView view) =>
      TripSectionSegments<TripItineraryView>(
        keyPrefix: 'itinerary',
        values: tripItineraryTabsFor(MediaQuery.sizeOf(context).width),
        codeOf: (v) => v.name,
        labelOf: (v) => tripItineraryTabLabel(l10n, v),
        iconOf: (v) => v.icon,
        selected: view,
        onChanged: _setView,
        compact: true,
        wordsFirst: true,
      );

  Widget _tabs(AppLocalizations l10n, TripItineraryView view) => Padding(
    padding: const EdgeInsets.fromLTRB(
      AmaterasuSpacing.md,
      0,
      AmaterasuSpacing.md,
      AmaterasuSpacing.sm,
    ),
    child: TripSectionSegments<TripItineraryView>(
      keyPrefix: 'itinerary',
      values: tripItineraryTabsFor(MediaQuery.sizeOf(context).width),
      codeOf: (v) => v.name,
      labelOf: (v) => tripItineraryTabLabel(l10n, v),
      iconOf: (v) => v.icon,
      selected: view,
      onChanged: _setView,
      compact: !amaterasuItineraryV2Enabled,
    ),
  );
}
