// Blocco H: carica un file nella cartella Drive del viaggio, dentro le
// sottocartelle indicate (Spese, Ricordi/<data>, Prenotazioni), trovate o
// create una volta sola. Il consenso Google si chiede solo se serve.

part of 'google_drive_archive_service.dart';

final _driveFolders = DriveFolderLock();

extension GoogleDriveUpload on GoogleDriveArchiveService {
  /// Uploads [bytes] as [fileName] into [rootFolderId]/[path] and returns
  /// the Drive link of the new file.
  Future<String> uploadToTripFolder({
    required String rootFolderId,
    required List<String> path,
    required String fileName,
    required String mimeType,
    required Uint8List bytes,
  }) async {
    if (!isAuthorized) await _authorizeQuietly();
    Future<String> run() =>
        _upload(rootFolderId, path, fileName, mimeType, bytes);
    try {
      return await run();
    } on drive.DetailedApiRequestError catch (error) {
      if (error.status != 401) rethrow;
      clearAuthorization();
      await _authorizeQuietly();
      return run();
    }
  }

  Future<void> _authorizeQuietly() async {
    _accessToken = kIsWeb
        ? await web_auth.authorizeGoogleDriveWeb(quiet: true)
        : (await reauthorizeNative())?.accessToken;
  }

  Future<String> _upload(
    String rootFolderId,
    List<String> path,
    String fileName,
    String mimeType,
    Uint8List bytes,
  ) async {
    final client = _createClient();
    final api = drive.DriveApi(client);
    try {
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
      final created = await api.files.create(
        drive.File()
          ..name = fileName
          // Giro 19: the app's name, to rename only what the app named.
          ..appProperties = {driveAppNameKey: fileName}
          ..parents = <String>[parent],
        uploadMedia: drive.Media(
          Stream<List<int>>.value(bytes),
          bytes.length,
          contentType: mimeType,
        ),
        $fields: 'id,webViewLink',
      );
      return created.webViewLink ??
          'https://drive.google.com/file/d/${created.id}/view';
    } on drive.DetailedApiRequestError catch (error) {
      // A folder deleted in Drive: search it again next time.
      if (error.status == 404) _driveFolders.clear();
      rethrow;
    } finally {
      client.close();
    }
  }
}
