// Giro 12, blocco B: Google Picker sul Web (web/amaterasu_drive_picker.js).
// Chiave e numero del progetto arrivano da --dart-define-from-file
// (.env.local.json, fuori da Git): AMATERASU_PICKER_API_KEY e
// AMATERASU_PICKER_APP_ID. Senza, il Picker resta spento.

import 'dart:js_interop';

@JS('amaterasuDrivePick')
external JSPromise<JSArray<JSString>> _pick(
  JSString token,
  JSString apiKey,
  JSString appId,
  JSString fileIds,
  JSString title,
);

const _apiKey = String.fromEnvironment('AMATERASU_PICKER_API_KEY');
const _appId = String.fromEnvironment('AMATERASU_PICKER_APP_ID');

/// Whether the Picker key and project number were given at build time.
bool get drivePickerConfigured =>
    _apiKey.trim().isNotEmpty && _appId.trim().isNotEmpty;

/// Shows the Picker on [fileIds]; the chosen folder ids, [] when closed.
Future<List<String>> pickDriveFolders({
  required String token,
  required List<String> fileIds,
  required String title,
}) async {
  if (!drivePickerConfigured) {
    throw StateError('Google Picker is not configured.');
  }
  final picked = await _pick(
    token.toJS,
    _apiKey.trim().toJS,
    _appId.trim().toJS,
    fileIds.join(',').toJS,
    title.toJS,
  ).toDart;
  return [for (final id in picked.toDart) id.toDart];
}
