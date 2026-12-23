// Parte di trip_bucket_list_page.dart (settimo giro, blocco A, interruttore
// amaterasuModuliAllineatiEnabled): la pagina come la tavola Bucket con il
// kit comune. Intestazione senza freccia (pagina della barra in basso),
// riga di riepilogo, Filtri e vista sulla stessa riga, "+" comune.

// ignore_for_file: invalid_use_of_protected_member
part of 'trip_bucket_list_page.dart';

extension _BucketV2Page on _TripBucketListPageState {
  /// Giro 11 (L, S48): the page talks about ideas.
  String get _add =>
      amaterasuPiccoli210Enabled ? _l.bucketAdd210 : _l.bucketAddV2;

  TripSectionView get _bucketView =>
      _viewMode == 'list' ? TripSectionView.list : TripSectionView.cards;

  Widget _bucketSummaryV2() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    final toVote = _items
        .where((i) => (_itemVotes[i.id] ?? const {})[uid] == null)
        .length;
    return FutureBuilder<int>(
      future: _totalCountFuture,
      builder: (context, snap) => Text(
        // Ottavo giro, blocco H: the votes are said on the cards.
        amaterasuUnaVoltaEnabled
            ? _l.sectionsSummaryBucketH(
                snap.data ?? _items.length,
                _members.length,
              )
            : _l.sectionsSummaryBucketV2(
                snap.data ?? _items.length,
                _members.length,
                toVote,
              ),
        key: const Key('bucket-summary'),
        style: const TextStyle(color: AmaterasuColors.textSecondary),
      ),
    );
  }

  Widget _bucketSearchField() => Padding(
    padding: const EdgeInsets.fromLTRB(
      AmaterasuSpacing.md,
      0,
      AmaterasuSpacing.md,
      AmaterasuSpacing.sm,
    ),
    child: TextField(
      key: const Key('bucket-search-field'),
      autofocus: true,
      decoration: InputDecoration(
        isDense: true,
        hintText: _l.bucketSearchActivityCityCategory,
        prefixIcon: const Icon(Icons.search_rounded),
      ),
      onChanged: (value) {
        setState(() => _filterSearch = value);
        if (value.trim().isNotEmpty) _loadAllForSearch();
      },
    ),
  );

  AsyncValue<List<BucketListItem>> _bucketState(List<BucketListItem> visible) {
    if (_items.isEmpty && _loading) return const AsyncValue.loading();
    if (_items.isEmpty && _error != null) {
      return AsyncValue.error(_error!, StackTrace.empty);
    }
    return AsyncValue.data(_items.isEmpty ? const [] : visible);
  }

  Widget _bucketListV2(List<BucketListItem> visible) => RefreshIndicator(
    color: AmaterasuColors.accentOrangeBright,
    onRefresh: _refresh,
    child: ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.md,
        0,
        AmaterasuSpacing.md,
        AmaterasuSpacing.aboveBottomBar,
      ),
      children: [
        _pendingDeletionEntry(),
        for (final item in visible)
          _focused(
            item,
            _bucketPickable(
              visible,
              item,
              _bucketView == TripSectionView.cards
                  ? _bucketCardV2(item)
                  : _bucketRowV2(item),
            ),
          ),
        if (visible.isEmpty)
          Text(
            _l.bucketNoResults,
            style: const TextStyle(color: AmaterasuColors.textSecondary),
          ),
        if (_hasMore)
          Center(
            child: AmaterasuButton.secondary(
              key: const Key('bucket-load-more'),
              label: _l.bucketLoadMoreActivities,
              onPressed: _busy ? null : _loadMore,
            ),
          ),
      ],
    ),
  );

  Widget _renderBucketPageV2(BuildContext context) {
    final visible = _visibleItems;
    void add() => _openEditor();
    final header = TripSectionHeader(
      tripId: widget.tripId,
      title: _l.glossBucketList,
      showBack: false,
      subtitle: _bucketSummaryV2(),
      // Giro 11 (G): not for "Solo lettura".
      action: TripCanGate.wrap(
        widget.tripId,
        TripAction.addEdit,
        amaterasuHeaderAdd(
          context,
          keyPrefix: 'bucket',
          label: _add,
          onAdd: add,
        ),
      ),
      actions: amaterasuFiltriRigaEnabled
          ? [_bucketPageMenu()]
          : [
              IconButton(
                key: const Key('bucket-search'),
                tooltip: _l.bucketSearch,
                onPressed: _toggleBucketSearch,
                icon: const Icon(Icons.search_rounded),
              ),
              IconButton(
                key: const Key('bucket-refresh'),
                tooltip: _l.bucketRefresh,
                onPressed: _refresh,
                icon: const Icon(Icons.refresh_rounded),
              ),
            ],
    );
    final toolbar = TripSectionToolbar(
      keyPrefix: 'bucket',
      groups: _bucketV2Groups(),
      view: _bucketView,
      onView: (v) => setState(() {
        _viewMode = v.code;
        _saveBucketPreferences();
      }),
      onClear: _bucketClearFilters,
      shown: visible.length,
      total: _items.length,
    );
    return AmaterasuListPage<BucketListItem>(
      header: header,
      top: Column(
        children: [if (_bucketSearchOpen) _bucketSearchField(), toolbar],
      ),
      items: _bucketState(visible),
      errorText: _l.bucketLoadFailed,
      onRetry: _refresh,
      onAdd: add,
      floatingAdd: TripCanGate.wrap(
        widget.tripId,
        TripAction.addEdit,
        amaterasuFloatingAdd(
          context,
          keyPrefix: 'bucket',
          label: _add,
          onAdd: add,
        ),
      ),
      maxWidth: AmaterasuLayout.wideMaxWidth,
      empty: TripSectionEmpty(
        keyPrefix: 'bucket',
        icon: Icons.favorite_rounded,
        text: _l.bucketEmptyV2,
        addLabel: _add,
        onAdd: add,
      ),
      body: (list) => _withBucketPanel(list, _bucketListV2(list)),
    );
  }
}
