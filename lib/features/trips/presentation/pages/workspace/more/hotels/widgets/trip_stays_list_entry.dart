// Parte di TripStaysList: la card di un alloggio nella vista scelta
// (card grande, compatta o riga), con le azioni rapide comuni. Settimo
// giro, blocco A: card corta comune, › verso la scheda, niente cestino.

// ignore_for_file: invalid_use_of_protected_member
part of 'trip_stays_list.dart';

extension _TripStaysListEntry on _TripStaysListState {
  Widget _entry(TripStay stay) {
    final w = widget;
    final onEdit = w.onEdit;
    final onDelete = w.onDelete;
    final view = w.view;
    final launch = w.launch;
    final today = w.today;
    final canDelete = w.canDelete;
    final guestNameOf = w.guestNameOf;
    final footerOf = w.footerOf;
    final expenseOf = w.expenseOf;
    final edit = onEdit == null ? null : () => onEdit(stay);
    final remove = onDelete == null ? null : () => onDelete(stay);
    final actions = TripStayQuickActions(
      stay: stay,
      expense: expenseOf?.call(stay),
      onEdit: edit,
      launch: launch,
      menu: TripSectionMenu(
        keyPrefix: 'stay',
        id: stay.id,
        onDelete: canDelete(stay) ? remove : null,
        dense: true,
      ),
    );
    if (amaterasuModuliAllineatiEnabled) return _entryV2(stay);
    if (view == TripStaysView.list) {
      return TripStayCompactCard(stay: stay, actions: actions, today: today);
    }
    if (view == TripStaysView.details) {
      return TripStayDetailsRow(stay: stay, actions: actions, today: today);
    }
    return TripStayCard(
      stay: stay,
      guestNames: stay.guestUids.map(guestNameOf).toList(),
      canDelete: canDelete(stay),
      onEdit: onEdit == null ? null : () => onEdit(stay),
      onDelete: onDelete == null ? null : () => onDelete(stay),
      footer: footerOf?.call(stay),
      launch: launch,
      today: today,
    );
  }
}

extension _TripStaysListEntryV2 on _TripStaysListState {
  Widget _entryV2(TripStay stay) {
    final w = widget;
    final onEdit = w.onEdit;
    final onDelete = w.onDelete;
    final edit = onEdit == null ? null : () => onEdit(stay);
    final remove = onDelete == null || !w.canDelete(stay)
        ? null
        : () => onDelete(stay);
    final actions = TripStayQuickActions(
      stay: stay,
      expense: w.expenseOf?.call(stay),
      onEdit: edit,
      launch: w.launch,
      // On the computer the › shows the stay in the panel on the right.
      onDetail: _panel
          ? () => setState(() => _picked = stay.id)
          : () => showTripStaySheetV2(
              context,
              stay,
              onEdit: edit,
              onDelete: remove,
              launch: w.launch,
              guestNames: stay.guestUids.map(w.guestNameOf).toList(),
            ),
    );
    // Giro 11 (D2): Elenco is the one row of every section.
    if (amaterasuFiltriRigaEnabled && w.view == TripStaysView.list) {
      return tripStayListRow(context, stay, onOpen: actions.onDetail);
    }
    return TripStayCardV2(
      stay: stay,
      // Ottavo giro, blocco F: the panel has the actions.
      actions: amaterasuPannelloAggiungeEnabled && _panel
          ? const SizedBox.shrink()
          : actions,
      today: w.today,
      photo: w.view == TripStaysView.cards,
    );
  }
}
