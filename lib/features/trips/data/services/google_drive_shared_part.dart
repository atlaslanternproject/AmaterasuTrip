// Giro 12, blocco B: Drive condiviso. Con drive.file l'app vede solo le
// cartelle create da lei o scelte nel Picker: qui controlla se ne vede una,
// carica un file proprio in quella cartella (mai cartelle nuove per chi non
// è Organizzatore) e prepara Spese, Ricordi e Prenotazioni per
// l'Organizzatore, che poi salva i loro id nel viaggio.

part of 'google_drive_archive_service.dart';

/// Role -> name of the subfolder (the same names as block H).
const driveSubfolderNames = {
  'expenses': 'Spese',
  'memories': 'Ricordi',
  'bookings': 'Prenotazioni',
};

extension GoogleDriveShared on GoogleDriveArchiveService {
  /// Access token for the Picker (consent only the first time).
  Future<String> driveToken() async {
    if (!isAuthorized) await _authorizeQuietly();
    final token = _accessToken;
    if (token == null || token.isEmpty) throw StateError('No Drive token.');
    return token;
  }

  /// Whether the app can see [folderId] (drive.file).
  Future<bool> canSeeFolder(String folderId) async {
    if (!isAuthorized) await _authorizeQuietly();
    final client = _createClient();
    try {
      final file =
          await drive.DriveApi(
                client,
              ).files.get(folderId, $fields: 'id,trashed')
              as drive.File;
      return file.trashed != true;
    } on drive.DetailedApiRequestError catch (error) {
      if (error.status == 404 || error.status == 403) return false;
      rethrow;
    } finally {
      client.close();
    }
  }

  /// Organiser: finds or creates the three subfolders; role -> id.
  Future<Map<String, String>> ensureTripSubfolders(String rootId) async {
    if (!isAuthorized) await _authorizeQuietly();
    final client = _createClient();
    final api = drive.DriveApi(client);
    try {
      return {
        for (final entry in driveSubfolderNames.entries)
          entry.key: await _driveFolders.folderId(
            rootId,
            entry.value,
            () async {
              final folder = await _findOrCreateFolder(
                api: api,
                folderName: entry.value,
                parentFolderId: rootId,
              );
              return folder.id!;
            },
          ),
      };
    } finally {
      client.close();
    }
  }
}
