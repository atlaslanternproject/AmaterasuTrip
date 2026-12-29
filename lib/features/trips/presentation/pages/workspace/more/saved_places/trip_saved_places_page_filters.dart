// Parte di trip_saved_places_page.dart: filtri (categoria, visitato),
// ordine (priorità, nome) e raggruppamento per zona o per giorno, con il
// titolo di gruppo mostrato dall'elenco comune.

// ignore_for_file: invalid_use_of_protected_member
part of 'trip_saved_places_page.dart';

extension _TripSavedPlacesFilters on _TripSavedPlacesPageState {
  List<TripSavedPlace> _sorted(List<TripSavedPlace> items) {
    final shown = _filter.apply(
      items,
      today: DateTime.now(),
      dayOf: (_) => null,
      kindOf: (p) => p.category.code,
      categoriesOf: (p) => p.customCategories,
    );
    shown.removeWhere(
      (p) =>
          (_visited == 'todo' && p.visited) ||
          (_visited == 'done' && !p.visited),
    );
    int byName(TripSavedPlace a, TripSavedPlace b) =>
        a.name.toLowerCase().compareTo(b.name.toLowerCase());
    int byPriority(TripSavedPlace a, TripSavedPlace b) {
      final rank = TripSectionPriority.rank(
        a.priority,
      ).compareTo(TripSectionPriority.rank(b.priority));
      return rank != 0 ? rank : byName(a, b);
    }

    return shown..sort(switch (_sort) {
      'name' => byName,
      // Places without area or day go last.
      'area' => (a, b) {
        final area = (a.area ?? '\u{10FFFF}').toLowerCase().compareTo(
          (b.area ?? '\u{10FFFF}').toLowerCase(),
        );
        return area != 0 ? area : byPriority(a, b);
      },
      'day' => (a, b) {
        final far = DateTime(9999);
        final day = (a.plannedDay ?? far).compareTo(b.plannedDay ?? far);
        return day != 0 ? day : byPriority(a, b);
      },
      _ => byPriority,
    });
  }

  /// Group titles when grouping by area or by day.
  String Function(TripSavedPlace)? _groupOf(
    BuildContext context, [
    List<TripSavedPlace> items = const [],
  ]) {
    final l10n = AppLocalizations.of(context)!;
    // Giro 20 (punto 45): one group for "Lisboa" and "Lisbona".
    final group = amaterasuZoneGrouper([for (final p in items) p.area]);
    return switch (_sort) {
      'area' when amaterasuDatiTestiEnabled =>
        (p) =>
            group(p.area, '${p.name} ${p.place.address ?? ''}') ??
            l10n.savedPlaceNoArea,
      'area' => (p) => p.area ?? l10n.savedPlaceNoArea,
      'day' =>
        (p) => p.plannedDay == null
            ? l10n.savedPlaceNoDay
            : AmaterasuDates.day(context, p.plannedDay!, full: true),
      _ => null,
    };
  }

  List<TripSectionFilterGroup> _groups(
    AppLocalizations l10n,
    List<TripSavedPlace> items,
  ) => [
    ...tripSectionFilterGroups(
      l10n,
      _filter,
      (f) => setState(() => _filter = f),
      kinds: [
        for (final c in TripSavedPlaceCategory.values)
          (c.code, TripSavedPlaceLabels.category(c, l10n)),
      ],
      dated: false,
      customCategories: tripSectionUsedCategories(
        items,
        (p) => p.customCategories,
      ),
    ),
    TripSectionFilterGroup(
      id: 'visited',
      title: l10n.savedPlaceVisited,
      options: [
        ('all', l10n.sectionsAll),
        ('todo', l10n.savedPlaceFilterTodo),
        ('done', l10n.savedPlaceFilterDone),
      ],
      selected: _visited,
      onSelected: (v) => setState(() => _visited = v),
    ),
    TripSectionFilterGroup(
      id: 'sort',
      title: l10n.filtersSort,
      isSort: true,
      options: [
        ('priority', l10n.savedPlaceSortPriority),
        ('name', l10n.restaurantSortName),
        ('area', l10n.savedPlaceGroupArea),
        ('day', l10n.savedPlaceGroupDay),
      ],
      selected: _sort,
      onSelected: (v) => setState(() => _sort = v),
    ),
  ];

  /// Blocco D (tavola LuoghiSalvati): il raccoglitore attorno all'elenco.
  /// Giro 11 (A3): with [_always] the collector also shows the toolbar
  /// and decides about the empty state (no place anywhere).
  Widget _collect(
    Widget list, {
    Widget? toolbar,
    Widget? empty,
    List<TripSavedPlace> items = const [],
  }) => amaterasuSectionsV2Enabled
      ? TripPlacesCollector(
          tripId: widget.tripId,
          pill: _pill,
          onPill: (p) => setState(() => _pill = p),
          savedList: list,
          toolbar: _always ? toolbar : null,
          empty: _always ? empty : null,
          onOwn: amaterasuPulsantiVeriEnabled
              ? (id) {
                  for (final p in items) {
                    if (p.id == id) _edit(p);
                  }
                }
              : null,
        )
      : list;

  /// Giro 11 (A3): the page always shows the places of the trip.
  bool get _always =>
      amaterasuDatiScorrimentoEnabled && amaterasuSectionsV2Enabled;
}
