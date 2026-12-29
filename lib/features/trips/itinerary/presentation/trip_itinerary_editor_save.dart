// Editor dell'Itinerario, il salvataggio: controlla le due ore (errori
// sotto i campi, giro 20 punto 9) e restituisce la voce cambiata.

part of 'trip_itinerary_editor.dart';

extension _EditorSave on _EditorState {
  /// Both times as "HH:MM"; null (and the errors shown) when wrong.
  ({String? time, String? end})? _times(AppLocalizations l10n) {
    final start = AmaterasuTimeText.of(_time.text);
    final end = AmaterasuTimeText.of(_end.text);
    String? time, until, timeError, endError;
    switch (start) {
      case AmaterasuTimeBad():
        timeError = l10n.itineraryTimeBad;
      case AmaterasuTimeOk(:final value):
        time = value;
      case AmaterasuTimeEmpty():
        break;
    }
    switch (end) {
      case AmaterasuTimeBad():
        endError = l10n.itineraryTimeBad;
      case AmaterasuTimeOk(:final value):
        until = value;
        if (start is AmaterasuTimeEmpty) {
          endError = l10n.itineraryEndWithoutStart;
        } else if (time != null && value.compareTo(time) < 0) {
          endError = l10n.itineraryEndBeforeStart;
        }
      case AmaterasuTimeEmpty():
        break;
    }
    _set(() {
      _timeError = timeError;
      _endError = endError;
    });
    if (timeError != null || endError != null) return null;
    return (time: time, end: until);
  }

  void _save() {
    final i = widget.item;
    final times = amaterasuOreScritteEnabled
        ? _times(AppLocalizations.of(context)!)
        : (time: _EditorState._old(_time), end: _EditorState._old(_end));
    if (times == null) return;
    final place = i.place;
    final zone = _text(_zone);
    Navigator.pop(
      context,
      i.copyWith(
        title: _text(_title) ?? i.title,
        day: _day,
        time: () => times.time,
        endTime: () => times.end,
        note: () => _text(_note),
        actual: () => _text(_actual),
        actualRef: () => _actualIds,
        place: () => place == null && zone == null
            ? null
            : TripItineraryPlace(
                name: place?.name ?? (_text(_title) ?? i.title),
                latitude: place?.latitude,
                longitude: place?.longitude,
                zone: zone,
              ),
      ),
    );
  }
}
