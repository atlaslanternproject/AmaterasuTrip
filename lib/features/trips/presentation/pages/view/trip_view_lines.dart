// Righe del viaggio in sola lettura (giro 11, J, 2.1.0): trasforma i dati
// che il server manda (solo i campi ammessi) in testi semplici per sezione.
// Le date arrivano come testo "AAAA-MM-GG" o come millisecondi.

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

String _join(List<Object?> parts, [String glue = ' · ']) => parts
    .map((p) => p?.toString().trim() ?? '')
    .where((p) => p.isNotEmpty)
    .join(glue);

List<Map<Object?, Object?>> _items(Object? list) => [
  for (final i in (list as List<Object?>? ?? const []))
    if (i is Map<Object?, Object?>) i,
];

/// Itinerary lines, by day and order.
List<String> tripViewItinerary(Object? list) {
  final items = _items(list)
    ..sort((a, b) {
      final day = tripViewDay(a['day']).compareTo(tripViewDay(b['day']));
      if (day != 0) return day;
      return ((a['order'] as num?) ?? 0).compareTo((b['order'] as num?) ?? 0);
    });
  return [
    for (final i in items)
      _join([tripViewDay(i['day']), i['time'], i['title'], i['placeName']]),
  ];
}

/// Stay lines: name, dates, city and the code only when shared.
List<String> tripViewStays(Object? list) => [
  for (final s in _items(list))
    _join([
      s['name'],
      _join([
        tripViewDay(s['checkInDate']),
        tripViewDay(s['checkOutDate']),
      ], ' → '),
      s['city'],
      s['confirmationCode'],
    ]),
];

/// Transport lines: from → to, date and time, carrier and number.
List<String> tripViewTransports(Object? list) => [
  for (final t in _items(list))
    _join([
      _join([t['fromName'], t['toName']], ' → '),
      _join([tripViewDay(t['departureDate']), t['departureTime']], ' '),
      _join([t['carrier'], t['number']], ' '),
      t['bookingCode'],
    ]),
];

/// Bucket list lines: name and city.
List<String> tripViewBucket(Object? list) => [
  for (final b in _items(list)) _join([b['name'], b['city']]),
];
