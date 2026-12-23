// Parte di TripSectionList: la singola voce come card, card compatta o
// riga secondo la vista scelta, con azioni rapide, menu ed eventuale
// spesa collegata. Spostata senza cambiamenti dal file principale.

part of 'trip_section_list.dart';

extension _TripSectionListItem<T extends TripSectionItem>
    on _TripSectionListState<T> {
  Widget _item(T item) {
    final w = widget;
    final keyPrefix = w.keyPrefix;
    final view = w.view;
    final launch = w.launch;
    final onEdit = w.onEdit;
    final extraOf = w.extraOf;
    final statusOf = w.statusOf;
    final entry = w.entryOf(item);
    final target = w.expenseOf?.call(item);
    final api = w.api;
    final canEdit = _canEdit(item);
    final remove = canEdit && w.canDelete(item) ? () => w.onDelete(item) : null;
    final compact = view != TripSectionView.cards;
    final actions = TripSectionQuickActions(
      keyPrefix: keyPrefix,
      entry: entry,
      expense: compact && target != null && api != null
          ? TripSectionExpenseButton(target: target, api: api)
          : null,
      onEdit: compact && canEdit ? () => onEdit(item) : null,
      itinerary:
          !canEdit ||
              w.itinerarySection == null ||
              !(w.itineraryIf?.call(item) ?? true)
          ? null
          : TripItineraryAddButton(
              tripId: item.tripId,
              section: w.itinerarySection!,
              refId: item.id,
              buttonKey: Key('$keyPrefix-quick-itinerary-${item.id}'),
            ),
      launch: launch,
      // Blocco C: sul computer la scheda sta nel pannello a destra.
      showDetail:
          !amaterasuInfoPanelEnabled ||
          AmaterasuLayout.formatOf(MediaQuery.sizeOf(context).width) !=
              AmaterasuFormat.desktop,
      onDetail: () => _openDetail(item),
      menu: TripSectionMenu(
        keyPrefix: keyPrefix,
        id: item.id,
        onDelete: remove,
        dense: compact,
      ),
    );
    // Giro 11 (D2): Elenco is one compact row, the same in every section.
    if (amaterasuFiltriRigaEnabled && view == TripSectionView.list) {
      return TripSectionListRow(
        keyPrefix: keyPrefix,
        id: item.id,
        leading: Icon(
          entry.icon,
          size: 20,
          color: AmaterasuColors.accentBudget,
        ),
        title: entry.title,
        subtitle: entry.highlight ?? entry.subtitle,
        status: statusOf?.call(item),
        inactive: entry.inactive,
        onOpen: _rowOpensSheet ? () => _openDetail(item) : null,
      );
    }
    return switch (view) {
      TripSectionView.list => TripSectionCompactCard(
        keyPrefix: keyPrefix,
        entry: entry,
        actions: actions,
      ),
      TripSectionView.details => TripSectionDetailsRow(
        keyPrefix: keyPrefix,
        entry: entry,
        actions: actions,
        status: statusOf?.call(item),
        expenseLinked: amaterasuUltimiSeiEnabled && target?.expenseId != null,
      ),
      TripSectionView.cards => TripSectionCard(
        keyPrefix: keyPrefix,
        entry: entry,
        actions: actions,
        launch: launch,
        onEdit: canEdit ? () => onEdit(item) : null,
        // Ottavo giro, blocco F: the panel on the right adds the rest.
        summary:
            amaterasuPannelloAggiungeEnabled &&
            amaterasuInfoPanelEnabled &&
            AmaterasuLayout.formatOf(MediaQuery.sizeOf(context).width) ==
                AmaterasuFormat.desktop,
        footer: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ?extraOf?.call(item),
            if (target != null && api != null)
              TripSectionExpenseFooter(target: target, api: api),
          ],
        ),
      ),
    };
  }
}

/// Giro 11 (D2): on the computer the panel beside the list shows the sheet.
extension _TripSectionRowOpen<T extends TripSectionItem>
    on _TripSectionListState<T> {
  bool get _rowOpensSheet =>
      !amaterasuInfoPanelEnabled ||
      AmaterasuLayout.formatOf(MediaQuery.sizeOf(context).width) !=
          AmaterasuFormat.desktop;
}
