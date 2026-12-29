// Parte di trip_bucket_list_page.dart (giro 2 del 16/12): pannello info
// comune sul computer (AmaterasuInfoLayout) con la scheda dell'attività,
// la stessa della finestra "Info". Mai vuoto: l'attività scelta o la
// prima. Il tocco sulla card la mostra nel pannello; sul telefono resta la
// freccia ›. Nessun dato o funzione della bucket list cambiati.

// ignore_for_file: invalid_use_of_protected_member
part of 'trip_bucket_list_page.dart';

extension _BucketInfoPanel on _TripBucketListPageState {
  /// The sheet of [item], shared by the Info window and the panel.
  TripSectionEntry _bucketEntry(BucketListItem item) => TripSectionEntry(
    id: item.id,
    icon: Icons.favorite_rounded,
    title: item.name,
    subtitle: [
      item.city,
      item.country,
    ].where((v) => v.trim().isNotEmpty).join(', '),
    chips: [
      TripSectionChip(
        label: _typeLabel(item.type),
        color: AmaterasuColors.accentAmber,
      ),
      if (item.customCategory case final c?)
        TripSectionChip(label: c, color: AmaterasuColors.accentAmber),
    ],
    lines: [
      if (item.address case final a?)
        TripSectionLine(
          (amaterasuRoundedIconsEnabled
              ? Icons.place_rounded
              : Icons.place_outlined),
          a,
        ),
      if (item.notes.trim().isNotEmpty)
        TripSectionLine(Icons.notes_rounded, item.notes),
    ],
    links: [
      for (final url in item.usefulLinks) (Uri.tryParse(url)?.host ?? url, url),
    ],
    photoPlaceId: item.googlePlaceId,
  );

  bool get _bucketPanel =>
      amaterasuInfoPanelV2Enabled && AmaterasuInfoLayout.shows(context);

  BucketListItem? _bucketShown(List<BucketListItem> visible) =>
      visible.where((i) => i.id == _bucketPicked).firstOrNull ??
      visible.firstOrNull;

  /// The list with the panel on the right (computer only).
  Widget _withBucketPanel(List<BucketListItem> visible, Widget list) {
    if (!_bucketPanel) return list;
    final shown = _bucketShown(visible);
    return AmaterasuInfoLayout(
      keyPrefix: 'bucket',
      list: list,
      panel: shown == null
          ? null
          : TripSectionDetail(
              key: Key('bucket-info-${shown.id}'),
              keyPrefix: 'bucket',
              entry: _bucketEntry(shown),
              // Giro 20 (S49, S51): like the card, no empty photo box;
              // the room goes to the text, the links and the votes.
              photoBox: !amaterasuPuntiMinoriEnabled,
              extra: _bucketPanelVotes(shown),
              actions: [
                tripSectionDetailActions(
                  context,
                  keyPrefix: 'bucket',
                  entry: _bucketEntry(shown),
                  onEdit: () => _openEditor(shown),
                  itinerary: TripItineraryAddButton(
                    tripId: widget.tripId,
                    section: TripSearchSection.bucketList,
                    refId: shown.id,
                  ),
                ),
              ],
            ),
    );
  }

  /// [child] that shows its activity in the panel when tapped.
  Widget _bucketPickable(
    List<BucketListItem> visible,
    BucketListItem item,
    Widget child,
  ) {
    if (!_bucketPanel) return child;
    final on = item.id == _bucketShown(visible)?.id;
    return GestureDetector(
      key: Key('bucket-pick-${item.id}'),
      onTap: () => setState(() => _bucketPicked = item.id),
      child: !on
          ? child
          : DecoratedBox(
              position: DecorationPosition.foreground,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
                border: Border.all(color: AmaterasuColors.primary, width: 2),
              ),
              child: child,
            ),
    );
  }
}
