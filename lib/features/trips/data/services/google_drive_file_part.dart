// Giro 19 (2.1.6): i file già caricati. Leggere nome e nome dato dall'app
// (appProperties), rinominare e spostare tra le cartelle Ricordi/<giorno>,
// i nomi già usati in una cartella e il cestino (mai cancellare per sempre).

part of 'google_drive_archive_service.dart';

/// The app-given name, kept in the file's appProperties.
const driveAppNameKey = 'amaterasuName';

/// What the app knows of one uploaded file.
class DriveFileInfo {
  const DriveFileInfo({
    required this.id,
    required this.name,
    this.appName,
    this.parents = const [],
  });

  final String id;
  final String name;

  /// Null for files uploaded before giro 19.
  final String? appName;
  final List<String> parents;
}

extension GoogleDriveFiles on GoogleDriveArchiveService {
  /// Asks Google for the permission (quietly) if it is not there yet.
  Future<void> prepareDrive() async {
    if (!isAuthorized) await _authorizeQuietly();
  }

  Future<T> _withDrive<T>(Future<T> Function(drive.DriveApi api) run) async {
    await prepareDrive();
    Future<T> once() async {
      final client = _createClient();
      try {
        return await run(drive.DriveApi(client));
      } finally {
        client.close();
      }
    }

    try {
      return await once();
    } on drive.DetailedApiRequestError catch (error) {
      if (error.status != 401) rethrow;
      clearAuthorization();
      await _authorizeQuietly();
      return once();
    }
  }

  Future<DriveFileInfo> fileInfo(String fileId) => _withDrive((api) async {
    final file =
        await api.files.get(fileId, $fields: 'id,name,appProperties,parents')
            as drive.File;
    return DriveFileInfo(
      id: file.id ?? fileId,
      name: file.name ?? '',
      appName: file.appProperties?[driveAppNameKey],
      parents: file.parents ?? const [],
    );
  });

  /// Names of the files (not folders) in [folderId] the app can see.
  Future<Set<String>> fileNamesIn(String folderId) => _withDrive((api) async {
    final list = await api.files.list(
      q:
          "'${_escapeQueryValue(folderId)}' in parents "
          "and mimeType != 'application/vnd.google-apps.folder' "
          "and trashed = false",
      spaces: 'drive',
      $fields: 'files(name)',
      pageSize: 1000,
    );
    return {for (final f in list.files ?? const <drive.File>[]) ?f.name};
  });

  /// New [name] (also kept as the app's name); moves when both parents
  /// are given.
  Future<void> updateTripFile(
    String fileId, {
    required String name,
    String? addParent,
    String? removeParent,
  }) => _withDrive((api) async {
    await api.files.update(
      drive.File()
        ..name = name
        ..appProperties = {driveAppNameKey: name},
      fileId,
      addParents: addParent,
      removeParents: removeParent,
      $fields: 'id',
    );
  });

  /// To the Drive trash (it can still be restored there).
  Future<void> trashTripFile(String fileId) => _withDrive((api) async {
    await api.files.update(drive.File()..trashed = true, fileId, $fields: 'id');
  });

  /// [rootFolderId]/[path], found or created once.
  Future<String> tripFolderAt(String rootFolderId, List<String> path) =>
      _withDrive((api) async {
        var parent = rootFolderId;
        for (final name in path) {
          final inside = parent;
          parent = await _driveFolders.folderId(inside, name, () async {
            final folder = await _findOrCreateFolder(
              api: api,
              folderName: name,
              parentFolderId: inside,
            );
            return folder.id!;
          });
        }
        return parent;
      });
}
