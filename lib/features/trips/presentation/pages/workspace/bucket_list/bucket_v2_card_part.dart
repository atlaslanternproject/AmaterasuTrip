// Parte di trip_bucket_list_page.dart (settimo giro, blocco A): la card
// BucketCardV2 con i dati di sempre, la riga comune delle azioni (niente
// cestino) e, nella vista Elenco, la riga compatta comune delle sezioni.

// ignore_for_file: invalid_use_of_protected_member
part of 'trip_bucket_list_page.dart';

extension _BucketV2Card on _TripBucketListPageState {
  int _bucketVoted(BucketListItem item) {
    final votes = _itemVotes[item.id] ?? const <String, BucketPriority>{};
    return _members.where(votes.containsKey).length;
  }

  BucketPriority? _bucketMine(BucketListItem item) =>
      (_itemVotes[item.id] ?? const {})[FirebaseAuth.instance.currentUser?.uid];

  String? _bucketGroupLevel(BucketListItem item) {
    final level = _priorityFor(item);
    return level == '-' ? null : level;
  }

  /// "Kyoto · Tempio · 120 min": city, category and time in one line.
  String _bucketLine(BucketListItem item) => [
    item.city,
    item.customCategory?.trim().isNotEmpty == true
        ? item.customCategory!
        : _typeLabel(item.type),
    if (item.durationMinutes != null) '${item.durationMinutes} min',
  ].where((v) => v.trim().isNotEmpty).join(' · ');

  /// The common row: itinerary, edit and the sheet (›), never delete.
  Widget _bucketActions(BucketListItem item) => TripSectionQuickActions(
    keyPrefix: 'bucket',
    entry: _bucketEntry(item),
    onEdit: () => _openEditor(item),
    showDetail: !_bucketPanel,
    itinerary: _bucketItineraryButton(item),
  );

  TripItineraryAddButton _bucketItineraryButton(BucketListItem item) =>
      TripItineraryAddButton(
        tripId: widget.tripId,
        section: TripSearchSection.bucketList,
        refId: item.id,
        buttonKey: Key('bucket-add-itinerary-${item.id}'),
      );

  Widget _bucketCardV2(BucketListItem item) {
    final placeId = item.googlePlaceId?.trim();
    final photo = InkWell(
      onTap: placeId == null || placeId.isEmpty
          ? null
          : () => AmaterasuLinkOpener.openMaps(
              context,
              AmaterasuWebLink.googleMaps(name: item.name, placeId: placeId)!,
              failedMessage: _l.bucketCouldNotOpenGoogle,
            ),
      child: BucketPlacePhoto(
        placeId: item.googlePlaceId,
        height: 154,
        languageCode: Localizations.localeOf(context).languageCode,
      ),
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: AmaterasuSpacing.cardGap),
      child: BucketCardV2(
        id: item.id,
        name: item.name,
        line: _bucketLine(item),
        photo: photo,
        myVote: _bucketMine(item),
        groupLevel: _bucketGroupLevel(item),
        voted: _bucketVoted(item),
        members: _members.length,
        onVote: (p) => _vote(item, p),
        // Ottavo giro, blocco F: votes and actions are in the panel.
        showVotes: !(amaterasuPannelloAggiungeEnabled && _bucketPanel),
        actions: amaterasuPannelloAggiungeEnabled && _bucketPanel
            ? const SizedBox.shrink()
            : _bucketActions(item),
      ),
    );
  }

  /// Vista Elenco: name, the line, the group vote and the same actions.
  /// Giro 11 (D2): the one row of every section (vote, name, line, ›).
  Widget _bucketRowV2(BucketListItem item) => amaterasuFiltriRigaEnabled
      ? Padding(
          padding: const EdgeInsets.only(bottom: AmaterasuSpacing.cardGap),
          child: TripSectionListRow(
            keyPrefix: 'bucket',
            id: item.id,
            leading: AmaterasuVoto(level: _bucketGroupLevel(item) ?? '-'),
            title: item.name,
            subtitle: _bucketLine(item),
            onOpen: _bucketPanel
                ? null
                : () => showTripSectionInfo(
                    context,
                    keyPrefix: 'bucket',
                    entry: _bucketEntry(item),
                    actions: [_bucketItineraryButton(item).asLabeled()],
                  ),
          ),
        )
      : Padding(
          key: Key('bucket-row-${item.id}'),
          padding: const EdgeInsets.only(bottom: AmaterasuSpacing.cardGap),
          child: AmaterasuCardSurface(
            today: bucketCardLook,
            padding: const EdgeInsets.all(AmaterasuSpacing.sm2),
            child: Row(
              children: [
                AmaterasuVoto(level: _bucketGroupLevel(item) ?? '-'),
                const SizedBox(width: AmaterasuSpacing.sm2),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AmaterasuColors.textCream,
                          fontFamily: AmaterasuFonts.title,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        _bucketLine(item),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AmaterasuColors.textSecondary,
                          fontSize: AmaterasuTextSize.label,
                        ),
                      ),
                    ],
                  ),
                ),
                _bucketActions(item),
              ],
            ),
          ),
        );
}
