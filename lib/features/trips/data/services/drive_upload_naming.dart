// Blocco H: nome chiaro del file caricato nel Drive ("2027-08-18 Cena
// Osaka.jpg") e nome della sottocartella di una data ("2027-08-18"). Senza
// caratteri che Drive o i sistemi operativi non accettano. Giro 19: id del
// file da un link, nomi doppi con " (2)" e quando si può rinominare.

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

/// Giro 19: the Drive id in a file link (`.../file/d/ID/...` or
/// `...?id=ID`), or null for any other link.
String? driveFileIdOf(String link) {
  final uri = Uri.tryParse(link.trim());
  if (uri == null || !uri.host.endsWith('google.com')) return null;
  final path = RegExp(r'/file/d/([A-Za-z0-9_-]{10,})').firstMatch(uri.path);
  if (path != null) return path.group(1);
  final id = uri.queryParameters['id'];
  return id != null && RegExp(r'^[A-Za-z0-9_-]{10,}$').hasMatch(id)
      ? id
      : null;
}

/// The extension of [name] with its dot (".jpg"), or ''.
String driveExtensionOf(String name) {
  final dot = name.lastIndexOf('.');
  return dot > 0 ? name.substring(dot) : '';
}

/// [name], or "name (2).jpg", "name (3).jpg"... when it is already taken.
String driveUniqueName(String name, Set<String> taken) {
  if (!taken.contains(name)) return name;
  final ext = driveExtensionOf(name);
  final base = name.substring(0, name.length - ext.length);
  for (var n = 2; ; n++) {
    final next = '$base ($n)$ext';
    if (!taken.contains(next)) return next;
  }
}

/// Giro 19: the app renames a file only when the name is still the one it
/// gave (appProperties); for older files without it, only when the name is
/// the one made from the old title and date. A name changed by hand stays.
bool driveMayRename({
  required String current,
  required String? appName,
  required String oldComputed,
}) => appName != null ? appName == current : current == oldComputed;
