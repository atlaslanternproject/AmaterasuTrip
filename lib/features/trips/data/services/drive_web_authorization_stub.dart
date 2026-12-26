// Autorizzazione Google Drive per le piattaforme non Web.

Future<String> authorizeGoogleDriveWeb({bool quiet = false}) async {
  throw UnsupportedError('Google Drive browser authorization is Web-only.');
}

/// Giro 19: nothing to load outside the Web.
void preloadGoogleDriveWeb() {}
