// Parte di TripSectionList (blocco C): la scheda di un elemento, la stessa
// nel pannello del computer e nella pagina intera del telefono. In alto
// "Modifica", in fondo una volta sola "Aggiungi all'itinerario" e le
// azioni rapide (mappa, spesa, contatti, cestino).

part of 'trip_section_list.dart';

extension _TripSectionListDetail<T extends TripSectionItem>
    on _TripSectionListState<T> {
  /// [page]: the context of the phone page (closed before a deletion).
  Widget _detail(T item, BuildContext? page) {
    final w = widget;
    final l10n = AppLocalizations.of(context)!;
    final entry = w.entryOf(item);
    final target = w.expenseOf?.call(item);
    final api = w.api;
    final remove = !w.canDelete(item)
        ? null
        : () {
            if (page != null) Navigator.of(page).pop();
            w.onDelete(item);
          };
    final itinerary =
        w.itinerarySection == null || !(w.itineraryIf?.call(item) ?? true)
        ? null
        : TripItineraryAddButton(
            tripId: item.tripId,
            section: w.itinerarySection!,
            refId: item.id,
            buttonKey: Key('${w.keyPrefix}-detail-itinerary-${item.id}'),
          );
    return TripSectionDetail(
      keyPrefix: w.keyPrefix,
      entry: entry,
      top: TextButton.icon(
        key: Key('${w.keyPrefix}-detail-edit-${item.id}'),
        style: TextButton.styleFrom(
          backgroundColor: AmaterasuColors.surfaceDeepOverlay,
        ),
        onPressed: () {
          if (page != null) Navigator.of(page).pop();
          w.onEdit(item);
        },
        icon: const Icon(Icons.edit_rounded),
        label: Text(l10n.sectionsDetailEdit),
      ),
      extra: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ?w.extraOf?.call(item),
          if (target != null && api != null)
            TripSectionExpenseFooter(target: target, api: api),
        ],
      ),
      actions: [
        ?itinerary?.asLabeled(),
        TripSectionQuickActions(
          keyPrefix: '${w.keyPrefix}-detail',
          entry: entry,
          launch: w.launch,
          showDetail: false,
          menu: TripSectionMenu(
            keyPrefix: '${w.keyPrefix}-detail',
            id: item.id,
            onDelete: remove,
            dense: true,
          ),
        ),
      ],
    );
  }

  /// The sheet as a page (phone and tablet: the arrow › of the card).
  void _openDetail(T item) => openTripSectionDetail(
    context,
    keyPrefix: widget.keyPrefix,
    entry: widget.entryOf(item),
    body: (page) => _detail(item, page),
  );
}
