// Parte di TripStaysList: la card di un alloggio nella vista scelta
// (card grande, compatta o riga), con le azioni rapide comuni.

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
