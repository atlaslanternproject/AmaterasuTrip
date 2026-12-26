// Autorizzazione Google Drive sul Web: legge il client ID
// da --dart-define GOOGLE_DRIVE_WEB_CLIENT_ID. Con quiet (blocco H, caricare
// un file) Google chiede il consenso solo la prima volta.

import 'dart:js_interop';

@JS('amaterasuDriveAuthorize')
external JSPromise<JSString> _authorizeGoogleDrive(
  JSString clientId,
  JSBoolean quiet,
);

@JS('amaterasuDrivePreload')
external void _preloadGoogleDrive();

/// Giro 19: loads the Google script when a file is chosen, so that the
/// permission on Save opens right after the tap (no popup blocked).
void preloadGoogleDriveWeb() {
  try {
    _preloadGoogleDrive();
  } catch (_) {}
}

Future<String> authorizeGoogleDriveWeb({bool quiet = false}) async {
  const clientId = String.fromEnvironment('GOOGLE_DRIVE_WEB_CLIENT_ID');

  if (clientId.trim().isEmpty) {
    throw StateError('GOOGLE_DRIVE_WEB_CLIENT_ID is not configured.');
  }

  final response = await _authorizeGoogleDrive(
    clientId.trim().toJS,
    quiet.toJS,
  ).toDart;
  final token = response.toDart.trim();

  if (token.isEmpty) {
    throw StateError('Google Drive did not return an access token.');
  }

  return token;
}
