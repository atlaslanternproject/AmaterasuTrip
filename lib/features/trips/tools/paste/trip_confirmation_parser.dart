// "Incolla una conferma" (blocco D, tavola IncollaConferma): legge dal
// testo di una mail di conferma il codice di prenotazione, i voli (numero,
// aeroporti, orari) e la prima data. Solo regole scritte a mano, niente AI,
// niente invii: il testo non esce dal dispositivo.

/// Una tratta trovata nel testo (es. "AY1772 VCE 10:40 → HEL 14:45").
class TripConfirmationLeg {
  const TripConfirmationLeg({
    required this.carrier,
    required this.number,
    required this.from,
    required this.to,
    this.departureTime,
    this.arrivalTime,
  });

  final String carrier;
  final String number;
  final String from;
  final String to;
  final String? departureTime;
  final String? arrivalTime;
}

/// Quello che si è capito dal testo; vuoto se non c'è niente di utile.
class TripConfirmation {
  const TripConfirmation({this.code, this.date, this.legs = const []});

  final String? code;
  final DateTime? date;
  final List<TripConfirmationLeg> legs;

  bool get isEmpty => code == null && date == null && legs.isEmpty;
}

final _code = RegExp(
  r'(?:booking\s*ref(?:erence)?|confirmation(?:\s*(?:code|number))?|'
  r'codice(?:\s*(?:di\s*)?(?:prenotazione|conferma))?|PNR|'
  r'prenotazione\s*n\.?|reservation\s*(?:code|number))\s*[:#nr.°]*\s*'
  r'([A-Z0-9][A-Z0-9-]{4,15})\b',
  caseSensitive: false,
);

final _leg = RegExp(
  r'\b([A-Z]{2}|[A-Z]\d|\d[A-Z])\s?(\d{1,4})\b[^\n]{0,20}?\b([A-Z]{3})\b'
  r'\s*(\d{1,2}[:.]\d{2})?\s*(?:→|->|–|-|>|to|a)\s*\b([A-Z]{3})\b'
  r'\s*(\d{1,2}[:.]\d{2})?',
);

const _months = {
  'gen': 1,
  'jan': 1,
  'feb': 2,
  'mar': 3,
  'apr': 4,
  'mag': 5,
  'may': 5,
  'giu': 6,
  'jun': 6,
  'lug': 7,
  'jul': 7,
  'ago': 8,
  'aug': 8,
  'set': 9,
  'sep': 9,
  'ott': 10,
  'oct': 10,
  'nov': 11,
  'dic': 12,
  'dec': 12,
};

final _isoDate = RegExp(r'\b(\d{4})-(\d{2})-(\d{2})\b');
final _numDate = RegExp(r'\b(\d{1,2})[/.](\d{1,2})[/.](\d{2,4})\b');
final _nameDate = RegExp(r'\b(\d{1,2})\s+([a-zA-Zà]{3,})\.?(?:\s+(\d{4}))?');

String? _time(String? raw) {
  if (raw == null) return null;
  final parts = raw.replaceAll('.', ':').split(':');
  final h = int.tryParse(parts[0]);
  final m = int.tryParse(parts[1]);
  if (h == null || m == null || h > 23 || m > 59) return null;
  return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
}

DateTime? _valid(int y, int m, int d) {
  if (m < 1 || m > 12 || d < 1 || d > 31) return null;
  final date = DateTime(y, m, d);
  return date.month == m ? date : null;
}

/// La prima data del testo; senza anno, la prossima dopo [today].
DateTime? tripConfirmationDate(String text, DateTime today) {
  final iso = _isoDate.firstMatch(text);
  if (iso != null) {
    return _valid(int.parse(iso[1]!), int.parse(iso[2]!), int.parse(iso[3]!));
  }
  final num = _numDate.firstMatch(text);
  if (num != null) {
    var y = int.parse(num[3]!);
    if (y < 100) y += 2000;
    return _valid(y, int.parse(num[2]!), int.parse(num[1]!));
  }
  for (final m in _nameDate.allMatches(text)) {
    final word = m[2]!.toLowerCase();
    final month = _months[word.substring(0, 3)];
    if (month == null) continue;
    final day = int.parse(m[1]!);
    final year = m[3] == null ? null : int.parse(m[3]!);
    if (year != null) return _valid(year, month, day);
    final guess = _valid(today.year, month, day);
    if (guess == null) return null;
    final start = DateTime(today.year, today.month, today.day);
    return guess.isBefore(start) ? _valid(today.year + 1, month, day) : guess;
  }
  return null;
}

/// Legge [text]; [today] serve alle date senza anno.
TripConfirmation parseTripConfirmation(String text, DateTime today) {
  final legs = [
    for (final m in _leg.allMatches(text))
      TripConfirmationLeg(
        carrier: m[1]!,
        number: m[2]!,
        from: m[3]!,
        departureTime: _time(m[4]),
        to: m[5]!,
        arrivalTime: _time(m[6]),
      ),
  ];
  return TripConfirmation(
    code: _code.firstMatch(text)?[1]?.toUpperCase(),
    date: tripConfirmationDate(text, today),
    legs: legs,
  );
}
