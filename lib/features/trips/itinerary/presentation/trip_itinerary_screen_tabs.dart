// Pagina Itinerario: le schede delle viste e, sotto, la riga comune dei
// filtri con la pillola "Filtri" a sinistra, come nelle altre sezioni
// (giro 14, punto 16; parte di trip_itinerary_screen.dart).

part of 'trip_itinerary_screen.dart';

extension _ItineraryScreenTabs on _State {
  List<Widget> _tabsAndFilters(
    AppLocalizations l10n,
    TripItineraryView view,
    TripItineraryFilters filters,
    Map<String, String> names,
    List<DateTime> days,
  ) => [
    _tabs(l10n, view),
    AmaterasuFilterBar(
      keyPrefix: 'itinerary',
      activeCount: filters.count,
      onOpen: () => showTripItineraryFilters(
        context,
        filters: _filters,
        names: names,
        days: view == TripItineraryView.map ? days : const [],
        onChanged: _setFilters,
      ),
      onClear: () => _setFilters(const TripItineraryFilters()),
    ),
  ];

  Widget _tabs(AppLocalizations l10n, TripItineraryView view) => Padding(
    padding: const EdgeInsets.fromLTRB(
      AmaterasuSpacing.md,
      0,
      AmaterasuSpacing.md,
      AmaterasuSpacing.sm,
    ),
    child: TripSectionSegments<TripItineraryView>(
      keyPrefix: 'itinerary',
      values: tripItineraryTabs,
      codeOf: (v) => v.name,
      labelOf: (v) => tripItineraryTabLabel(l10n, v),
      iconOf: (v) => v.icon,
      selected: view,
      onChanged: _setView,
      compact: !amaterasuItineraryV2Enabled,
    ),
  );
}
