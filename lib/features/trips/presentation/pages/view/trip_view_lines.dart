// Righe del viaggio in sola lettura (giro 11, J, 2.1.0): trasforma i dati
// che il server manda (solo i campi ammessi) in righe per sezione. Le date
// arrivano come testo "AAAA-MM-GG" o come millisecondi. Giro 14 (punto 26):
// ogni riga ha un titolo e una riga sotto, come le righe dell'app, e le
// date sono scritte come nell'app ("11 ago 2027", "4 – 7 gennaio 2027").
// Giro 16 (punto 7): nell'Itinerario mai il nome due volte.

import 'package:amaterasutrip/core/format/amaterasu_format.dart';

/// One row: the name and the line under it.
typedef TripViewRow = ({String title, String subtitle});

/// "AAAA-MM-GG" from a text date or milliseconds; '' when missing.
String tripViewDay(Object? value) {
  if (value is num) {
    final d = DateTime.fromMillisecondsSinceEpoch(value.toInt());
    return '${d.year.toString().padLeft(4, '0')}-'
        '${d.month.toString().padLeft(2, '0')}-'
        '${d.day.toString().padLeft(2, '0')}';
  }
  return value is String ? value : '';
}

DateTime? _date(Object? value) => DateTime.tryParse(tripViewDay(value));

/// The day as in the app ("mer 11 ago", "11 ago 2027"); '' when missing.
String tripViewDayText(Object? value, String locale, {DateTime? now}) {
  final d = _date(value);
  return d == null ? '' : amaterasuFormatData(d, locale, now: now);
}

/// "4 – 7 gennaio 2027"; one day alone when the other is missing.
String tripViewPeriod(
  Object? start,
  Object? end,
  String locale, {
  DateTime? now,
}) {
  final a = _date(start), b = _date(end);
  if (a == null || b == null) {
    return tripViewDayText(start ?? end, locale, now: now);
  }
  return amaterasuFormatPeriodo(a, b, locale, now: now, fullMonth: true);
}

String _join(List<Object?> parts, [String glue = ' · ']) => parts
    .map((p) => p?.toString().trim() ?? '')
    .where((p) => p.isNotEmpty)
    .join(glue);

List<Map<Object?, Object?>> _items(Object? list) => [
  for (final i in (list as List<Object?>? ?? const []))
    if (i is Map<Object?, Object?>) i,
];

/// Giro 16 (punto 7): the place, unless it is the name again.
String? _placeNotName(Object? place, Object? title) {
  final p = place?.toString().trim() ?? '';
  final t = title?.toString().trim() ?? '';
  return p.toLowerCase() == t.toLowerCase() ? null : p;
}

/// Itinerary rows, by day and order: the name, then day, time and place.
/// Giro 20 (punto 43): by time inside a day, and a stay says "Check-in"
/// or "Check-out" ([stays] and the two labels from the page).
List<TripViewRow> tripViewItinerary(
  Object? list,
  String locale, {
  DateTime? now,
  Object? stays,
  String Function(String name)? checkIn,
  String Function(String name)? checkOut,
}) {
  final items = _items(list)
    ..sort((a, b) {
      final day = tripViewDay(a['day']).compareTo(tripViewDay(b['day']));
      if (day != 0) return day;
      if (stays != null) {
        final time = '${a['time'] ?? ''}'.compareTo('${b['time'] ?? ''}');
        if (time != 0) return time;
      }
      return ((a['order'] as num?) ?? 0).compareTo((b['order'] as num?) ?? 0);
    });
  String title(Map<Object?, Object?> i) {
    final name = _join([i['title']]);
    final day = tripViewDay(i['day']);
    for (final s in _items(stays)) {
      if (_join([s['name']]).toLowerCase() != name.toLowerCase()) continue;
      if (checkIn != null && tripViewDay(s['checkInDate']) == day) {
        return checkIn(name);
      }
      if (checkOut != null && tripViewDay(s['checkOutDate']) == day) {
        return checkOut(name);
      }
    }
    return name;
  }

  return [
    for (final i in items)
      (
        title: title(i),
        subtitle: _join([
          tripViewDayText(i['day'], locale, now: now),
          i['time'],
          _placeNotName(i['placeName'], i['title']),
        ]),
      ),
  ];
}

/// Stay rows: name; dates, city and the code only when shared.
List<TripViewRow> tripViewStays(
  Object? list,
  String locale, {
  DateTime? now,
}) => [
  for (final s in _items(list))
    (
      title: _join([s['name']]),
      subtitle: _join([
        tripViewPeriod(s['checkInDate'], s['checkOutDate'], locale, now: now),
        s['city'],
        s['confirmationCode'],
      ]),
    ),
];

/// Transport rows: from → to; date and time, carrier and number, code.
List<TripViewRow> tripViewTransports(
  Object? list,
  String locale, {
  DateTime? now,
}) => [
  for (final t in _items(list))
    (
      title: _join([t['fromName'], t['toName']], ' → '),
      subtitle: _join([
        _join([
          tripViewDayText(t['departureDate'], locale, now: now),
          t['departureTime'],
        ], ' '),
        _join([t['carrier'], t['number']], ' '),
        t['bookingCode'],
      ]),
    ),
];

/// Bucket list rows: name and city.
List<TripViewRow> tripViewBucket(Object? list) => [
  for (final b in _items(list))
    (title: _join([b['name']]), subtitle: _join([b['city']])),
];
