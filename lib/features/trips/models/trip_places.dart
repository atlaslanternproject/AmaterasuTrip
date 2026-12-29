// Giro 20 (punto 10): tutte le città del viaggio, la destinazione e quelle
// aggiunte dopo (destinationData.otherPlaces), con il nome corto della
// città e la regola per riconoscere la stessa città scritta in due lingue.

import 'trip.dart';

/// "Lisbona, Portogallo" -> "Lisbona".
String tripPlaceCity(String label) => label.split(',').first.trim();

/// The destination first, then the other cities, each once.
List<String> tripPlaceLabels(Trip trip) {
  final out = <String>[];
  for (final label in [
    trip.destination,
    ...?trip.destinationData?.otherPlaces,
  ]) {
    final city = tripPlaceCity(label);
    if (city.isEmpty) continue;
    if (out.any((o) => amaterasuSameCity(tripPlaceCity(o), city))) continue;
    out.add(label.trim());
  }
  return out;
}

/// The cities of the trip as shown in Home: "Lisbona · Porto".
String tripPlacesLine(Trip trip) {
  final labels = tripPlaceLabels(trip);
  if (labels.length < 2) return trip.destination;
  return labels.map(tripPlaceCity).join(' · ');
}

/// Lower case, without accents ("Belém" -> "belem").
String amaterasuPlain(String s) => _plain(s);

String _plain(String s) {
  const from = 'àáâãäåèéêëìíîïòóôõöùúûüçñ';
  const to = 'aaaaaaeeeeiiiiooooouuuucn';
  final b = StringBuffer();
  for (final ch in s.toLowerCase().trim().split('')) {
    final i = from.indexOf(ch);
    b.write(i < 0 ? ch : to[i]);
  }
  return b.toString();
}

/// The same city written in two ways ("Lisboa" and "Lisbona", "Milano" and
/// "Milan"): same start (4 letters) and almost the same length. When it is
/// not sure, two names stay two cities.
bool amaterasuSameCity(String a, String b) {
  final x = _plain(a), y = _plain(b);
  if (x.isEmpty || y.isEmpty) return false;
  if (x == y) return true;
  if (x.length < 4 || y.length < 4) return false;
  return x.substring(0, 4) == y.substring(0, 4) &&
      (x.length - y.length).abs() <= 1;
}

/// Giro 20 (punto 45): groups by zone with "Lisboa" and "Lisbona" as one
/// (the first name found among [zones]); a place without zone goes to a
/// zone named in its [text] (name or address). When it is not sure, the
/// zone stays as it is (null: "Senza zona").
String? Function(String? zone, String text) amaterasuZoneGrouper(
  Iterable<String?> zones,
) {
  final known = <String>[];
  String? clean(String? z) => (z?.trim().isEmpty ?? true) ? null : z!.trim();
  String? same(String? z) {
    if (z == null) return null;
    for (final k in known) {
      if (amaterasuSameCity(k, z)) return k;
    }
    known.add(z);
    return z;
  }

  for (final z in zones) {
    same(clean(z));
  }
  return (zone, text) {
    final z = same(clean(zone));
    if (z != null) return z;
    final words = _plain(text).split(RegExp(r'[^a-z0-9]+'));
    for (final k in known) {
      final plain = _plain(k);
      if (words.any(
        (w) => w == plain || (w.length >= 5 && amaterasuSameCity(w, k)),
      )) {
        return k;
      }
    }
    return null;
  };
}
