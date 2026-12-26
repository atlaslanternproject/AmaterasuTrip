// Giro 19 (2.1.6): i file scelti in una scheda restano qui finché non si
// salva ("si carica quando salvi"); Annulla prima di salvare = niente nel
// Drive. Tiene anche i file caricati nel tentativo di salvataggio in corso,
// per riprovare con lo stesso link o metterli nel cestino.

import 'package:flutter/foundation.dart';

import 'package:amaterasutrip/core/files/amaterasu_picked_file.dart';
import 'package:amaterasutrip/features/trips/data/services/drive_upload_naming.dart';
import 'package:amaterasutrip/features/trips/providers/trip_drive_upload_provider.dart';

class TripDrivePending extends ChangeNotifier {
  TripDrivePending({this.max = 10});

  /// Files at most (links and files together count in the form).
  final int max;

  final List<AmaterasuPickedFile> files = [];

  /// Links uploaded in this saving attempt (not saved yet).
  final List<String> uploaded = [];

  /// While the files go to Drive ("Caricamento nel Drive…").
  bool uploading = false;

  void add(AmaterasuPickedFile file) {
    files.add(file);
    notifyListeners();
  }

  void removeAt(int index) {
    files.removeAt(index);
    notifyListeners();
  }

  TripDriveUploader? _uploader;

  /// Who uploaded: the same one puts the files in the trash.
  void attach(TripDriveUploader uploader) => _uploader = uploader;

  void clearFiles() {
    files.clear();
    notifyListeners();
  }

  /// The form closes: files uploaded for an item never saved go to the
  /// Drive trash (never deleted for good).
  @override
  void dispose() {
    final uploader = _uploader;
    if (uploader != null) {
      for (final link in uploaded) {
        final id = driveFileIdOf(link);
        if (id != null) uploader.trash(id).ignore();
      }
    }
    uploaded.clear();
    super.dispose();
  }

  void setUploading(bool value) {
    uploading = value;
    notifyListeners();
  }
}
