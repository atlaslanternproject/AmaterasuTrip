// Parte di trip_drive_folder_page.dart: le azioni sulla cartella (controlla,
// apri, ricollega, scegli o cambia), spostate da Gestione viaggio nel giro
// 18 con la stessa logica e lo stesso permesso manageArchive.

part of 'trip_drive_folder_page.dart';

extension _TripDriveFolderActions on _TripDriveFolderPageState {
  void _say(String text) {
    if (mounted) showAmaterasuMessage(context, text, replace: true);
  }

  void _busy(bool on) {
    if (mounted) _set(() => _working = on);
  }

  void _startCheck(TripCloudArchive archive) {
    if (_checkStarted || archive.provider != TripCloudProvider.googleDrive) {
      return;
    }
    _checkStarted = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _verify(archive);
    });
  }

  Future<void> _verify(TripCloudArchive archive, {bool tell = false}) async {
    if (_working) return;
    final l10n = AppLocalizations.of(context)!;
    _busy(true);
    try {
      final result = await ref
          .read(tripArchiveManagementServiceProvider)
          .verify(archive, requestAuthorization: tell);
      if (!mounted) return;
      _set(() {
        _status = result.status;
        _folderName = result.folderName;
      });
      if (tell && result.status == TripArchiveStatus.available) {
        _say(l10n.tripDriveFolderChecked);
      }
    } catch (_) {
      if (mounted) _set(() => _status = TripArchiveStatus.error);
      _say(l10n.tripManagementOperationError);
    } finally {
      _busy(false);
    }
  }

  Future<void> _open(TripCloudArchive archive) async {
    if (_working) return;
    final l10n = AppLocalizations.of(context)!;
    _busy(true);
    try {
      await ref.read(tripArchiveManagementServiceProvider).open(archive);
    } catch (_) {
      _say(l10n.tripManagementOperationError);
    } finally {
      _busy(false);
    }
  }

  Future<void> _reconnect(TripCloudArchive archive) async {
    if (_working) return;
    final l10n = AppLocalizations.of(context)!;
    _busy(true);
    try {
      final result = await ref
          .read(tripArchiveManagementServiceProvider)
          .reconnect(archive);
      if (!mounted) return;
      _set(() {
        _status = result.status;
        _folderName = result.folderName;
      });
      _say(
        result.status == TripArchiveStatus.available
            ? l10n.tripDriveFolderReconnected
            : l10n.tripDriveFolderReconnectNoAccess,
      );
    } catch (_) {
      _say(l10n.tripManagementOperationError);
    } finally {
      _busy(false);
    }
  }

  Future<void> _choose(Trip trip) async {
    if (_working) return;
    final l10n = AppLocalizations.of(context)!;
    final current = trip.cloudArchive;
    if (current != null && current.folderId.trim().isNotEmpty) {
      final ok = await confirmAmaterasuAction(
        context,
        title: l10n.tripDriveFolderChangeTitle,
        body: l10n.tripDriveFolderChangeBody,
        confirmLabel: l10n.tripDriveFolderChange,
        keyPrefix: 'drive-folder-change',
        mascot: HikariMoods.choice,
      );
      if (!ok || !mounted) return;
    }
    final selection = await Navigator.of(context)
        .push<TripCloudArchiveSelection>(
          MaterialPageRoute<TripCloudArchiveSelection>(
            builder: (_) => TripCloudArchivePage(currentArchive: current),
          ),
        );
    if (selection == null || !mounted) return;
    _busy(true);
    try {
      final folderName = const TripArchiveNamingService().buildTripFolderName(
        tripName: trip.name,
        destination: trip.destination,
        startDate: trip.startDate,
        endDate: trip.endDate,
      );
      final archive = await ref
          .read(googleDriveArchiveServiceProvider)
          .createTripArchive(
            tripName: folderName,
            parentFolderId: selection.parentFolderId,
          );
      await ref
          .read(tripManagementRepositoryProvider)
          .updateCloudArchive(tripId: trip.id, archive: archive);
      if (!mounted) return;
      _set(() {
        _status = TripArchiveStatus.available;
        _folderName = archive.folderName;
        _checkStarted = true;
      });
      _say(l10n.tripDriveFolderChanged);
    } catch (_) {
      _say(l10n.tripManagementOperationError);
    } finally {
      _busy(false);
    }
  }
}
