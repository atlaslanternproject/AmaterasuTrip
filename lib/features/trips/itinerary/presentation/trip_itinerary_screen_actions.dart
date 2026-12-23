// Pagina Itinerario: "Aggiungi", le azioni delle righe (Info, modifica,
// elimina, riordina) e i pulsanti della testata (Aggiorna, Filtri,
// Aggiungi), le schede delle viste (parte di trip_itinerary_screen.dart).

part of 'trip_itinerary_screen.dart';

extension _ItineraryScreenActions on _State {
  Future<void> _add({
    required TripItineraryRepository repo,
    required List<DateTime> days,
    required DateTime day,
    required List<TripItineraryRef> catalog,
    required List<TripItineraryItem> saved,
  }) => _run(() async {
    final items = await addTripItineraryItem(
      context,
      day: day,
      days: days,
      tripId: widget.tripId,
      uid: _uid ?? '',
      catalog: catalog,
      linked: {for (final i in saved) '${i.section?.name}/${i.refId}'},
      createNew: (section) async {
        final id = await createTripSectionElement(
          context,
          ref,
          tripId: widget.tripId,
          uid: _uid ?? '',
          section: section,
        );
        if (id == null) return null;
        // Read again: the new element comes with its dates and parts.
        final data = await ref.refresh(
          tripMapDataProvider(widget.tripId).future,
        );
        return data.catalog
            .where((c) => c.section == section && c.refId == id)
            .firstOrNull;
      },
    );
    // New items always at the end of their day; then the user reorders.
    for (final i in TripItineraryLogic.atEnd(saved, items ?? const [])) {
      await repo.save(i);
    }
    // The day just used is the default of the next addition.
    if (items != null && items.isNotEmpty) {
      TripItineraryDayMemory.remember(widget.tripId, items.last.day);
    }
  });

  TripItineraryActions _actions({
    required TripItineraryRepository repo,
    required bool filtered,
    required List<DateTime> days,
    required List<TripItineraryRef> catalog,
    required List<TripItineraryItem> saved,
    required Map<String, TripItineraryRef> live,
    required String? ownerUid,
  }) {
    TripItineraryItem liveOf(TripItineraryItem i) =>
        live['${i.section?.name}/${i.refId}']?.applyTo(i) ?? i;
    return TripItineraryActions(
      units: ref.watch(amaterasuAppearanceProvider).units,
      // Quick reorder with the arrows, only without filters.
      onReorder: filtered ? null : (l) => _run(() => repo.reorder(l)),
      // Same Info window as the Map (with "Portami alla selezione").
      onInfo: (i) => showTripMapInfo(
        context,
        tripId: widget.tripId,
        point: TripMapPoint(
          id: i.id,
          title: i.title,
          place: i.place ?? TripItineraryPlace(name: i.title),
          section: i.section,
          refId: i.refId,
          day: i.day,
          time: i.time,
          status: i.status,
        ),
      ),
      canDelete: (i) => i.createdByUid == _uid || ownerUid == _uid,
      sleepOf: (d) => switch (tripItinerarySleepAt(catalog, d)) {
        final s? => amaterasuShownName(s),
        null => null,
      },
      transitOf: amaterasuTripDataV2Enabled
          ? (d) => tripItineraryTransitAt(catalog, d)
          : null,
      onEdit: (shown) => _run(() async {
        // The saved item (not the row with the name of the element).
        final i = liveOf(
          saved.where((s) => s.id == shown.id).firstOrNull ?? shown,
        );
        final changed = await editTripItineraryItem(
          context,
          item: i,
          days: days,
          catalog: catalog,
          datesFromElement:
              live['${i.section?.name}/${i.refId}']?.dated ?? false,
        );
        if (changed != null) {
          await repo.save(changed);
          TripItineraryDayMemory.remember(widget.tripId, changed.day);
        }
      }),
      // A transport part takes the other parts of the same transport along.
      onDelete: (i) => _run(() async {
        for (final x
            in i.part == null
                ? [i]
                : saved.where(
                    (x) => x.section == i.section && x.refId == i.refId,
                  )) {
          await repo.delete(x);
        }
      }),
    );
  }

  List<Widget> _headerActions(
    AppLocalizations l10n, {
    required TripItineraryFilters filters,
    required Map<String, String> names,
    required List<DateTime> days,
    required TripItineraryView view,
    required Future<void> Function() onAdd,
  }) => [
    IconButton(
      key: const Key('itinerary-refresh'),
      tooltip: l10n.searchRefresh,
      icon: const Icon(
        (amaterasuRoundedIconsEnabled ? Icons.refresh_rounded : Icons.refresh),
        color: AmaterasuColors.textPrimary,
      ),
      onPressed: () => ref.invalidate(tripMapDataProvider(widget.tripId)),
    ),
    AmaterasuFilterIconButton(
      keyPrefix: 'itinerary',
      activeCount: filters.count,
      onPressed: () => showTripItineraryFilters(
        context,
        filters: _filters,
        names: names,
        days: view == TripItineraryView.map ? days : const [],
        onChanged: _setFilters,
      ),
    ),
    // Giro 2, blocco D: on computers "Aggiungi voce" written, like the
    // other sections; on phones the "+" stays.
    // Settimo giro, blocco B: on the phone the "+" is at the bottom.
    if (amaterasuPiuFiltriEnabled &&
        amaterasuAddIsFloating(context, adaptive: true))
      const SizedBox.shrink()
    else if (amaterasuModuliApprovati2Enabled &&
        !amaterasuAddIsFloating(context, adaptive: true))
      amaterasuHeaderAdd(
        context,
        keyPrefix: 'itinerary',
        label: l10n.itineraryAdd,
        onAdd: () {
          if (days.isNotEmpty) onAdd();
        },
        adaptive: true,
      )!
    else
      IconButton(
        key: const Key('itinerary-add'),
        tooltip: l10n.itineraryAdd,
        icon: const Icon(
          (amaterasuRoundedIconsEnabled
              ? Icons.add_circle_rounded
              : Icons.add_circle_outline),
          color: AmaterasuColors.accentOrange,
        ),
        onPressed: days.isEmpty ? null : onAdd,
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
