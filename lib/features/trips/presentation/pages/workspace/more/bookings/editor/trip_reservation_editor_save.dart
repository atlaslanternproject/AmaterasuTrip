// Salvataggio dell'editor di una prenotazione: controlli del codec, poi
// i file Drive scelti (giro 19) e infine la prenotazione.

part of 'trip_reservation_editor.dart';

extension _TripReservationEditorSave on _TripReservationEditorState {
  TripReservation _item() =>
      _draft.toItem(tripId: widget.tripId, authorUid: widget.authorUid);

  Future<void> _save() {
    final l10n = AppLocalizations.of(context)!;
    final item = _item();
    return saveWith(
      problems: [
        for (final p in const TripReservationCodec().problems(item))
          TripSectionLabels.problem(
            p,
            l10n,
            fieldLabel: (_) => l10n.reservationName,
            other: (p) => p.field == 'tickets'
                ? l10n.reservationErrTickets
                : l10n.transportErrTime,
          ),
      ],
      // Giro 19: built again, with the links of the files just uploaded.
      save: () => widget.onSave(_item()),
      drive: _drive,
    );
  }
}
