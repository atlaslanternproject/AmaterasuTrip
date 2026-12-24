// Blocco H: nome chiaro del file caricato nel Drive ("2027-08-18 Cena
// Osaka.jpg") e nome della sottocartella di una data ("2027-08-18"). Senza
// caratteri che Drive o i sistemi operativi non accettano.

/// "AAAA-MM-GG" of [date].
String driveDayName(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';

/// "2027-08-18 Cena Osaka.jpg": date, cleaned title (or the original
/// name without extension when the title is empty) and [extension].
String driveFileName({
  required DateTime date,
  required String title,
  required String originalName,
  required String extension,
}) {
  var base = _clean(title);
  if (base.isEmpty) {
    final dot = originalName.lastIndexOf('.');
    base = _clean(dot >= 0 ? originalName.substring(0, dot) : originalName);
  }
  if (base.length > 80) base = base.substring(0, 80).trim();
  final day = driveDayName(date);
  return '${base.isEmpty ? day : '$day $base'}$extension';
}

String _clean(String value) => value
    .replaceAll(RegExp(r'[\\/:*?"<>|\x00-\x1F]'), ' ')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();
