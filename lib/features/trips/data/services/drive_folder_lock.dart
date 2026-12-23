// Blocco H: "mai cartelle doppie". Se due caricamenti cercano o creano la
// stessa cartella insieme, aspettano la stessa ricerca (una cartella sola);
// l'id trovato resta in memoria e si usa prima di cercare per nome.

class DriveFolderLock {
  final _known = <String, String>{};
  final _pending = <String, Future<String>>{};

  /// Id of the folder [name] inside [parentId]: the remembered one, or
  /// the result of [findOrCreate], run once even when called together.
  Future<String> folderId(
    String parentId,
    String name,
    Future<String> Function() findOrCreate,
  ) {
    final key = '$parentId/$name';
    final known = _known[key];
    if (known != null) return Future.value(known);
    return _pending.putIfAbsent(key, () async {
      try {
        final id = await findOrCreate();
        _known[key] = id;
        return id;
      } finally {
        _pending.remove(key);
      }
    });
  }

  /// Forgets [parentId]/[name] (e.g. the folder was deleted in Drive).
  void forget(String parentId, String name) => _known.remove('$parentId/$name');

  void clear() => _known.clear();
}
