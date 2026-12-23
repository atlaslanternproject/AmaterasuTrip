// Parte di trip_bucket_list_page.dart: contenuto della pagina
// (filtri, ricerca, elenco delle attività).

// ignore_for_file: invalid_use_of_protected_member
part of 'trip_bucket_list_page.dart';

extension _BucketMethodPageView on _TripBucketListPageState {
  Widget _renderBucketPage(BuildContext context) {
    const bg = AmaterasuColors.surfaceDeep;
    const surface = AmaterasuColors.surface;
    const cream = AmaterasuColors.textPrimary;
    const muted = AmaterasuColors.textSecondary;
    const orange = AmaterasuColors.accentOrangeBright;
    const gold = AmaterasuColors.accentGoldLight;
    final cities = {
      ..._items.map((e) => e.city),
      if (_filterCity.isNotEmpty) _filterCity,
    }.toList()..sort();
    final cats =
        _items
            .map(
              (e) => e.customCategory?.isNotEmpty == true
                  ? e.customCategory!
                  : e.type.name,
            )
            .toSet()
            .union({if (_filterCategory.isNotEmpty) _filterCategory})
            .toList()
          ..sort();
    final visible = _visibleItems;

    Widget filter(
      String label,
      String value,
      List<DropdownMenuItem<String>> choices,
      ValueChanged<String?> change,
    ) {
      return SizedBox(
        width: 162,
        child: DropdownButtonFormField<String>(
          isExpanded: true,
          key: ValueKey(label + value),
          initialValue: value,
          dropdownColor: surface,
          style: const TextStyle(
            color: cream,
            fontSize: AmaterasuTextSize.label,
          ),
          decoration: InputDecoration(
            labelText: label,
            labelStyle: const TextStyle(color: muted),
            filled: true,
            fillColor: surface,
            isDense: true,
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: AmaterasuColors.borderOrange),
              borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
            ),
          ),
          items: choices,
          onChanged: change,
        ),
      );
    }

    DropdownMenuItem<String> option(String value, String label) =>
        DropdownMenuItem(
          value: value,
          child: Text(label, overflow: TextOverflow.ellipsis),
        );

    Widget brief(BucketListItem item, bool details) {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      final votes = _itemVotes[item.id] ?? const <String, BucketPriority>{};
      final average = _averageFor(item);
      final count = _members.where((m) => votes.containsKey(m)).length;
      return Container(
        margin: const EdgeInsets.only(bottom: AmaterasuSpacing.legacy10),
        padding: const EdgeInsets.all(AmaterasuSpacing.sm2),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(AmaterasuRadius.legacy17),
          border: Border.all(color: AmaterasuColors.borderOrange, width: 1.6),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (!details)
                  SizedBox(
                    width: 92,
                    height: 94,
                    child: InkWell(
                      onTap: item.googlePlaceId?.isNotEmpty == true
                          ? () => launchUrl(
                              Uri.https('www.google.com', '/maps/search/', {
                                'api': '1',
                                'query': item.name,
                                'query_place_id': item.googlePlaceId!,
                              }),
                              mode: LaunchMode.platformDefault,
                            )
                          : null,
                      child: BucketPlacePhoto(
                        placeId: item.googlePlaceId,
                        height: 94,
                        languageCode: Localizations.localeOf(
                          context,
                        ).languageCode,
                      ),
                    ),
                  ),
                if (!details) const SizedBox(width: AmaterasuSpacing.legacy10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: cream,
                          fontSize: AmaterasuTextSize.legacy16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: AmaterasuSpacing.legacy5),
                      Text(
                        item.city,
                        style: const TextStyle(
                          color: muted,
                          fontSize: AmaterasuTextSize.label,
                        ),
                      ),
                      const SizedBox(height: AmaterasuSpacing.legacy5),
                      Text(
                        item.customCategory?.trim().isNotEmpty == true
                            ? item.customCategory!
                            : _typeLabel(item.type),
                        style: const TextStyle(
                          color: muted,
                          fontSize: AmaterasuTextSize.label,
                        ),
                      ),
                      const SizedBox(height: AmaterasuSpacing.legacy6),
                      Text(
                        '${_l.bucketGroup}: ${_priorityFor(item)}  ·  '
                        '${_l.bucketAverage}: ${count == 0 ? '-' : average.toStringAsFixed(1)}',
                        style: const TextStyle(
                          color: gold,
                          fontSize: AmaterasuTextSize.label,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                IconButton(
                  tooltip: _l.bucketEdit,
                  onPressed: () => _openEditor(item),
                  icon: const Icon(
                    (amaterasuRoundedIconsEnabled
                        ? Icons.edit_rounded
                        : Icons.edit_outlined),
                    color: gold,
                  ),
                ),
              ],
            ),
            ...[
              const SizedBox(height: AmaterasuSpacing.legacy10),
              Text(
                _l.bucketYourPriority,
                style: const TextStyle(
                  color: muted,
                  fontSize: AmaterasuTextSize.label,
                ),
              ),
              const SizedBox(height: AmaterasuSpacing.legacy6),
              Row(
                children: [
                  for (final priority in BucketPriority.values)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          right: AmaterasuSpacing.legacy5,
                        ),
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: votes[uid] == priority
                                ? orange
                                : AmaterasuLegacySurfaces.cFF36271E,
                            foregroundColor: cream,
                            minimumSize: const Size(0, 38),
                            padding: EdgeInsets.zero,
                          ),
                          onPressed: () => _vote(item, priority),
                          child: Text(priority.name.toUpperCase()),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      );
    }

    Widget bucketFilterPanel(void Function(VoidCallback) update) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(
          AmaterasuSpacing.sm2,
          AmaterasuSpacing.legacy18,
          AmaterasuSpacing.sm2,
          AmaterasuSpacing.legacy20,
        ),
        decoration: const BoxDecoration(
          color: surface,
          border: Border(
            bottom: BorderSide(
              color: AmaterasuLegacyTones.cFF503629,
              width: 1.6,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: _l.bucketSearchActivityCityCategory,
                prefixIcon: const Icon(
                  (amaterasuRoundedIconsEnabled
                      ? Icons.search_rounded
                      : Icons.search),
                ),
                border: const OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() => _filterSearch = value);
                update(() {});
                if (value.trim().isNotEmpty) _loadAllForSearch();
              },
            ),
            const SizedBox(height: AmaterasuSpacing.legacy10),
            if (_searchLoading)
              Padding(
                padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm),
                child: Text(_l.bucketLoadingActivities),
              ),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 360),
              child: SingleChildScrollView(
                child: Wrap(
                  spacing: 7,
                  runSpacing: 6,
                  children: [
                    filter(
                      _l.bucketCity,
                      _filterCity,
                      [
                        option('', _l.bucketAll),
                        for (final city in cities) option(city, city),
                      ],
                      (value) => update(() => _filterCity = value ?? ''),
                    ),
                    filter(
                      _l.bucketCategory,
                      _filterCategory,
                      [
                        option('', _l.bucketAll),
                        for (final category in cats)
                          option(
                            category,
                            BucketItemType.values.any(
                                  (type) => type.name == category,
                                )
                                ? _typeLabel(
                                    BucketItemType.values.firstWhere(
                                      (type) => type.name == category,
                                    ),
                                  )
                                : category,
                          ),
                      ],
                      (value) => update(() => _filterCategory = value ?? ''),
                    ),
                    filter(
                      _l.bucketPriority,
                      _filterPriority,
                      [
                        option('', _l.bucketAll),
                        for (final priority in ['SS', 'S', 'A', 'B', '-'])
                          option(priority, priority),
                      ],
                      (value) => update(() => _filterPriority = value ?? ''),
                    ),
                    filter(
                      _l.bucketVotes2,
                      _filterVoting,
                      [
                        option('', _l.bucketAll),
                        option('complete', _l.bucketComplete),
                        option('pending', _l.bucketPending),
                      ],
                      (value) => update(() => _filterVoting = value ?? ''),
                    ),
                    filter(
                      _l.bucketMyVote,
                      _filterMine,
                      [
                        option('', _l.bucketAll),
                        option('voted', _l.bucketVoted),
                        option('pending', _l.bucketToVote),
                      ],
                      (value) => update(() => _filterMine = value ?? ''),
                    ),
                    filter(
                      _l.bucketSort,
                      _sortMode,
                      [
                        option('priority', _l.bucketGroupPriority),
                        option('average', _l.bucketAverageVote),
                        option('interested', _l.bucketVoters),
                        option('city', _l.bucketCity),
                        option('name', _l.bucketName),
                        option('date', _l.bucketCreationDate),
                      ],
                      (value) => update(() => _sortMode = value ?? 'priority'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AmaterasuSpacing.sm2),
            Text(
              _l.bucketSortDirection,
              style: const TextStyle(
                color: cream,
                fontSize: AmaterasuTextSize.bodySmall,
              ),
            ),
            const SizedBox(height: AmaterasuSpacing.sm),
            SegmentedButton<bool>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(value: true, label: Text(_l.bucketAscending)),
                ButtonSegment(value: false, label: Text(_l.bucketDescending)),
              ],
              selected: {_sortAscending},
              onSelectionChanged: (value) =>
                  update(() => _sortAscending = value.first),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                icon: const Icon(
                  (amaterasuRoundedIconsEnabled
                      ? Icons.filter_alt_off_rounded
                      : Icons.filter_alt_off_outlined),
                  size: 17,
                ),
                label: Text(_l.bucketResetFiltersAndSorting),
                onPressed: () => update(() {
                  _filterCity = '';
                  _filterCategory = '';
                  _filterPriority = '';
                  _filterVoting = '';
                  _filterMine = '';
                  _filterSearch = '';
                  _sortMode = 'priority';
                  _sortAscending = false;
                }),
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AmaterasuLayout.wideMaxWidth,
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AmaterasuSpacing.md,
                    AmaterasuSpacing.sm,
                    AmaterasuSpacing.md,
                    AmaterasuSpacing.legacy6,
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        tooltip: MaterialLocalizations.of(
                          context,
                        ).backButtonTooltip,
                        onPressed: () => context.go('/trips/${widget.tripId}'),
                        icon: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: cream,
                        ),
                      ),
                      const SizedBox(width: AmaterasuSpacing.xs),
                      Expanded(
                        child: amaterasuSectionsV2Enabled
                            ? Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [_bucketTitle(cream), _summaryLine()],
                              )
                            : _bucketTitle(cream),
                      ),
                      IconButton(
                        tooltip: _l.bucketRefresh,
                        onPressed: _refresh,
                        icon: const Icon(
                          (amaterasuRoundedIconsEnabled
                              ? Icons.refresh_rounded
                              : Icons.refresh),
                          color: cream,
                        ),
                      ),

                      // Shared filter button with the count (COERENZA E5).
                      AmaterasuFilterIconButton(
                        keyPrefix: 'bucket',
                        activeCount: [
                          _filterCity,
                          _filterCategory,
                          _filterPriority,
                          _filterVoting,
                          _filterMine,
                          _filterSearch.trim(),
                        ].where((v) => v.isNotEmpty).length,
                        onPressed: () {
                          showAmaterasuChoiceSheet<void>(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: surface,
                            useSafeArea: true,
                            builder: (sheetContext) {
                              return StatefulBuilder(
                                builder: (sheetContext, setSheetState) {
                                  return ConstrainedBox(
                                    constraints: BoxConstraints(
                                      maxHeight:
                                          MediaQuery.sizeOf(
                                            sheetContext,
                                          ).height *
                                          0.90,
                                    ),
                                    child: SingleChildScrollView(
                                      padding: const EdgeInsets.all(
                                        AmaterasuSpacing.md,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  _l.bucketFiltersAndSorting,
                                                  style: const TextStyle(
                                                    color: cream,
                                                    fontSize:
                                                        AmaterasuTextSize.title,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                              ),
                                              IconButton(
                                                tooltip:
                                                    MaterialLocalizations.of(
                                                      context,
                                                    ).closeButtonTooltip,
                                                onPressed: () =>
                                                    Navigator.pop(sheetContext),
                                                icon: const Icon(
                                                  (amaterasuRoundedIconsEnabled
                                                      ? Icons.close_rounded
                                                      : Icons.close),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(
                                            height: AmaterasuSpacing.sm2,
                                          ),
                                          bucketFilterPanel((change) {
                                            setState(change);
                                            setSheetState(() {});
                                            _saveBucketPreferences();
                                          }),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          );
                        },
                      ),
                      IconButton(
                        tooltip: _l.bucketNewActivity,
                        onPressed: () => _openEditor(),
                        icon: const Icon(
                          (amaterasuRoundedIconsEnabled
                              ? Icons.add_circle_rounded
                              : Icons.add_circle_outline),
                          color: orange,
                        ),
                      ),
                    ],
                  ),
                ),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SegmentedButton<String>(
                    segments: [
                      ButtonSegment(
                        value: 'cards',
                        label: Text(_l.bucketCards),
                        icon: const Icon(
                          (amaterasuRoundedIconsEnabled
                              ? Icons.grid_view_rounded
                              : Icons.grid_view),
                        ),
                      ),
                      ButtonSegment(
                        value: 'list',
                        label: Text(_l.bucketList),
                        icon: const Icon(
                          (amaterasuRoundedIconsEnabled
                              ? Icons.view_list_rounded
                              : Icons.view_list),
                        ),
                      ),
                      ButtonSegment(
                        value: 'details',
                        label: Text(_l.bucketDetails),
                        icon: const Icon(
                          (amaterasuRoundedIconsEnabled
                              ? Icons.table_rows_rounded
                              : Icons.table_rows),
                        ),
                      ),
                    ],
                    selected: {_viewMode},
                    onSelectionChanged: (values) => setState(() {
                      _viewMode = values.first;
                      _saveBucketPreferences();
                    }),
                  ),
                ),
                const SizedBox(height: AmaterasuSpacing.sm),

                Expanded(
                  child: _withBucketPanel(
                    visible,
                    RefreshIndicator(
                      color: orange,
                      onRefresh: _refresh,
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(
                          AmaterasuSpacing.md,
                          AmaterasuSpacing.legacy14,
                          AmaterasuSpacing.md,
                          AmaterasuSpacing.legacy30,
                        ),
                        children: [
                          _pendingDeletionEntry(),
                          FutureBuilder<int>(
                            future: _totalCountFuture,
                            builder: (context, snapshot) {
                              final total = snapshot.data;

                              return Padding(
                                padding: const EdgeInsets.only(
                                  bottom: AmaterasuSpacing.sm2,
                                ),
                                child: Text(
                                  total == null
                                      ? _l.bucketCountingActivities
                                      : _l.bucketTotalLoaded(
                                          total,
                                          visible.length,
                                        ),
                                  style: const TextStyle(
                                    color: muted,
                                    fontSize: AmaterasuTextSize.label,
                                  ),
                                ),
                              );
                            },
                          ),
                          if (_hasMore)
                            Text(
                              _l.bucketFiltersApplyToLoaded,
                              style: const TextStyle(
                                color: muted,
                                fontSize: AmaterasuTextSize.label,
                              ),
                            ),
                          // Quinto giro (blocco B): the cards already loaded
                          // are shown while the rest is still loading.
                          if (_loading &&
                              (!amaterasuBugPrivacyEnabled || _items.isEmpty))
                            const Center(child: AmaterasuLoader())
                          else ...[
                            if (_error != null)
                              Text(
                                _l.bucketLoadFailed,
                                style: const TextStyle(color: orange),
                              ),
                            for (final item in visible)
                              _focused(
                                item,
                                _bucketPickable(
                                  visible,
                                  item,
                                  _viewMode == 'cards'
                                      ? _buildActivityCard(item)
                                      : brief(item, _viewMode == 'details'),
                                ),
                              ),
                            if (visible.isEmpty && _error == null && !_loading)
                              Text(
                                _l.bucketNoResults,
                                style: const TextStyle(color: muted),
                              ),
                            if (_hasMore)
                              Center(
                                child: OutlinedButton(
                                  onPressed: _busy ? null : _loadMore,
                                  child: Text(_l.bucketLoadMoreActivities),
                                ),
                              ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
