// Giro 12, blocco B: senza Web il Picker non c'è; chi non è Organizzatore
// incolla un link come prima.

/// Whether the Picker key and project number were given at build time.
bool get drivePickerConfigured => false;

/// Never used without the Web.
Future<List<String>> pickDriveFolders({
  required String token,
  required List<String> fileIds,
  required String title,
}) => throw UnsupportedError('Google Picker is only on the Web.');
