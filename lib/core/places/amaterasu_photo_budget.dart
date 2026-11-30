// Regole di costo delle foto Google (30/11/2026): una sola foto per luogo,
// chiesta solo al tocco, al massimo [sessionMax] richieste per sessione,
// ricordata in memoria finché l'app resta aperta (mai salvata). Al primo
// errore (quota esaurita 429 o foto non caricata) le foto si fermano per
// tutta la sessione: si vede l'icona del luogo e non si riprova.

abstract final class AmaterasuPhotoBudget {
  /// Photo requests allowed in one session (daily quota: 30).
  static const sessionMax = 8;

  static bool _blocked = false;
  static int _used = 0;

  /// Place id -> photo with its authors (null: the place has no photo).
  static final _photos = <String, Object?>{};

  /// True when photos stop for the session (quota or error).
  static bool get blocked => _blocked;

  /// A new request is allowed (not blocked, under the session limit).
  static bool get canAsk => !_blocked && _used < sessionMax;

  /// The place was already asked in this session.
  static bool known(String placeId) => _photos.containsKey(placeId);

  /// The remembered photo of [placeId] (the caller's own type), if any.
  static T? photoOf<T>(String placeId) {
    final v = _photos[placeId];
    return v is T ? v : null;
  }

  /// Counts one request; false when it is not allowed.
  static bool take() {
    if (!canAsk) return false;
    _used++;
    return true;
  }

  static void remember(String placeId, Object? photo) =>
      _photos[placeId] = photo;

  /// Quota exhausted or a photo failed: no more requests this session.
  static void block([String? placeId]) {
    _blocked = true;
    if (placeId != null) _photos[placeId] = null;
  }

  /// Only for tests.
  static void reset() {
    _blocked = false;
    _used = 0;
    _photos.clear();
  }
}
