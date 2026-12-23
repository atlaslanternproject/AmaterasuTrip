// Parte di trip_bucket_list_page.dart (settimo giro, blocco A): i filtri e
// l'ordine di sempre della bucket list passati al popup Filtri comune
// (TripSectionToolbar). Stesse scelte, stessi valori, stesse preferenze.

// ignore_for_file: invalid_use_of_protected_member
part of 'trip_bucket_list_page.dart';

extension _BucketV2Filters on _TripBucketListPageState {
  /// Changes a choice, redraws and remembers it (as the old panel did).
  void _bucketPick(VoidCallback change) {
    setState(change);
    _saveBucketPreferences();
  }

  String _bucketCategoryLabel(String category) {
    final type = BucketItemType.values.where((t) => t.name == category);
    return type.isEmpty ? category : _typeLabel(type.first);
  }

  List<TripSectionFilterGroup> _bucketV2Groups() {
    final cities = {
      ..._items.map((e) => e.city),
      if (_filterCity.isNotEmpty) _filterCity,
    }.where((c) => c.trim().isNotEmpty).toList()..sort();
    final cats = {
      for (final e in _items)
        e.customCategory?.isNotEmpty == true ? e.customCategory! : e.type.name,
      if (_filterCategory.isNotEmpty) _filterCategory,
    }.toList()..sort();
    final all = ('', _l.bucketAll);
    return [
      TripSectionFilterGroup(
        id: 'city',
        title: _l.bucketCity,
        options: [all, for (final c in cities) (c, c)],
        selected: _filterCity,
        onSelected: (v) => _bucketPick(() => _filterCity = v),
      ),
      TripSectionFilterGroup(
        id: 'category',
        title: _l.bucketCategory,
        options: [all, for (final c in cats) (c, _bucketCategoryLabel(c))],
        selected: _filterCategory,
        onSelected: (v) => _bucketPick(() => _filterCategory = v),
      ),
      TripSectionFilterGroup(
        id: 'priority',
        title: _l.bucketPriority,
        options: [
          all,
          for (final p in ['SS', 'S', 'A', 'B', '-']) (p, p),
        ],
        selected: _filterPriority,
        onSelected: (v) => _bucketPick(() => _filterPriority = v),
      ),
      TripSectionFilterGroup(
        id: 'voting',
        title: _l.bucketVotes2,
        options: [
          all,
          ('complete', _l.bucketComplete),
          ('pending', _l.bucketPending),
        ],
        selected: _filterVoting,
        onSelected: (v) => _bucketPick(() => _filterVoting = v),
      ),
      TripSectionFilterGroup(
        id: 'mine',
        title: _l.bucketMyVote,
        options: [all, ('voted', _l.bucketVoted), ('pending', _l.bucketToVote)],
        selected: _filterMine,
        onSelected: (v) => _bucketPick(() => _filterMine = v),
      ),
      TripSectionFilterGroup(
        id: 'sort',
        title: _l.bucketSort,
        isSort: true,
        options: [
          ('priority', _l.bucketGroupPriority),
          ('average', _l.bucketAverageVote),
          ('interested', _l.bucketVoters),
          ('city', _l.bucketCity),
          ('name', _l.bucketName),
          ('date', _l.bucketCreationDate),
        ],
        selected: _sortMode,
        onSelected: (v) => _bucketPick(() => _sortMode = v),
      ),
      TripSectionFilterGroup(
        id: 'direction',
        title: _l.bucketSortDirection,
        isSort: true,
        options: [('desc', _l.bucketDescending), ('asc', _l.bucketAscending)],
        selected: _sortAscending ? 'asc' : 'desc',
        onSelected: (v) => _bucketPick(() => _sortAscending = v == 'asc'),
      ),
    ];
  }

  /// "Azzera filtri": every filter and the search; the order stays.
  void _bucketClearFilters() => _bucketPick(() {
    _filterCity = '';
    _filterCategory = '';
    _filterPriority = '';
    _filterVoting = '';
    _filterMine = '';
    _filterSearch = '';
  });

  void _toggleBucketSearch() => setState(() {
    _bucketSearchOpen = !_bucketSearchOpen;
    if (!_bucketSearchOpen) _filterSearch = '';
  });

  /// Giro 11 (D1): Cerca and Aggiorna in the "⋮" menu, as in Spese.
  Widget _bucketPageMenu() => AmaterasuPageMenu(
    menuKey: 'bucket-menu',
    items: [
      ('bucket-search', _l.bucketSearch, _toggleBucketSearch),
      ('bucket-refresh', _l.bucketRefresh, _refresh),
    ],
  );
}
