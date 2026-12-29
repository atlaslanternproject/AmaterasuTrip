// Validazione dei link web dell'app, con le stesse regole della bucket list
// e di firestore.rules: http o https, dominio non vuoto, al massimo 2048
// caratteri, spazi iniziali e finali ignorati.

abstract final class AmaterasuWebLink {
  /// Longest accepted link, as in firestore.rules (validBucketLink).
  static const maxLength = 2048;

  /// The link as an address to open, or null when it is not valid.
  static Uri? parse(String? raw) {
    final text = raw?.trim() ?? '';
    if (text.isEmpty || text.length > maxLength || text.contains(' ')) {
      return null;
    }
    final uri = Uri.tryParse(text);
    if (uri == null ||
        (uri.scheme != 'https' && uri.scheme != 'http') ||
        uri.host.isEmpty) {
      return null;
    }
    return uri;
  }

  static bool isValid(String? raw) => parse(raw) != null;

  static final _withScheme = RegExp(
    r'https?://[^\s<>"]+',
    caseSensitive: false,
  );
  static final _bare = RegExp(
    r'^(www\.)?[a-z0-9-]+(\.[a-z0-9-]+)+(/\S*)?$',
    caseSensitive: false,
  );

  /// Giro 20 (punto 54): what is pasted becomes a link. A text with one
  /// link keeps the link (Google Foto shares "Guarda il mio album:
  /// https://photos.app.goo.gl/…"); without https:// it is added. Anything
  /// else is returned trimmed, so the field can say it is wrong.
  static String tidy(String raw) {
    final text = raw.trim();
    if (text.isEmpty) return text;
    final found = _withScheme.allMatches(text).toList();
    if (found.length == 1) {
      return found.single.group(0)!.replaceAll(RegExp(r'[.,;:!?)\]]+$'), '');
    }
    if (found.isNotEmpty) return text;
    final words = [
      for (final w in text.split(RegExp(r'\s+')))
        if (_bare.hasMatch(w)) w,
    ];
    if (words.length == 1) return 'https://${words.single}';
    return text;
  }

  /// Giro 20 (punto 55): a Google Drive folder link gives its readable
  /// name (after #, "" when none); null for any other link.
  static String? driveFolderName(String raw) {
    final uri = Uri.tryParse(raw.trim());
    if (uri == null ||
        uri.host != 'drive.google.com' ||
        !uri.path.contains('/folders/')) {
      return null;
    }
    try {
      return Uri.decodeComponent(uri.fragment);
    } on ArgumentError {
      return uri.fragment;
    }
  }

  /// Text shown on a link chip: the site name (host), or [fallback].
  static String label(String raw, String fallback) =>
      Uri.tryParse(raw.trim())?.host.isNotEmpty == true
      ? Uri.parse(raw.trim()).host
      : fallback;

  /// Google Maps address of a place: by Google place id when known,
  /// otherwise by coordinates. Null when neither is available.
  static Uri? googleMaps({
    required String name,
    String? placeId,
    double? latitude,
    double? longitude,
  }) {
    final id = placeId?.trim() ?? '';
    if (id.isNotEmpty) {
      return Uri.https('www.google.com', '/maps/search/', {
        'api': '1',
        'query': name,
        'query_place_id': id,
      });
    }
    if (latitude != null && longitude != null) {
      return Uri.https('www.google.com', '/maps/search/', {
        'api': '1',
        'query': '$latitude,$longitude',
      });
    }
    return null;
  }

  /// Google Maps directions to [place] (searched by name): the app is not a
  /// navigator, the route opens in Google Maps.
  static Uri directionsTo(String place) => Uri.https(
    'www.google.com',
    '/maps/dir/',
    {'api': '1', 'destination': place},
  );

  /// Google Maps walking directions to a position.
  static Uri directionsToPosition(double latitude, double longitude) =>
      Uri.https('www.google.com', '/maps/dir/', {
        'api': '1',
        'destination': '$latitude,$longitude',
        'travelmode': 'walking',
      });
}
