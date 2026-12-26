// Parte di trip_drive_folder_page.dart: il contenuto della pagina. La card
// con nome e stato, il pulsante principale, le righe delle altre azioni
// (mai doppie), la condivisione per l'Organizzatore e "La cartella resta tua".

part of 'trip_drive_folder_page.dart';

extension _TripDriveFolderBody on _TripDriveFolderPageState {
  Widget _body(Trip trip, bool canManage) {
    final l10n = AppLocalizations.of(context)!;
    final archive = trip.cloudArchive;
    final linked = archive != null && archive.folderId.trim().isNotEmpty;
    final google = linked && archive.provider == TripCloudProvider.googleDrive;
    if (google) _startCheck(archive);
    final checking = _working && _status == TripArchiveStatus.unchecked;
    final plan = tripDriveFolderPlan(
      linked: linked,
      google: google,
      status: _status,
      checking: checking,
    );
    final status = tripDriveFolderStatusText(
      l10n,
      linked: linked,
      google: google,
      status: _status,
      checking: checking,
    );
    final name = linked
        ? (_folderName ?? archive.folderName)
        : l10n.tripSettingsDrive;
    VoidCallback? run(TripDriveFolderAction a) {
      if (_working || !canManage) return null;
      return switch (a) {
        TripDriveFolderAction.open => () => _open(archive!),
        TripDriveFolderAction.reconnect => () => _reconnect(archive!),
        TripDriveFolderAction.verify => () => _verify(archive!, tell: true),
        TripDriveFolderAction.choose ||
        TripDriveFolderAction.change => () => _choose(trip),
      };
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.pageEdge,
        AmaterasuSpacing.sm2,
        AmaterasuSpacing.pageEdge,
        AmaterasuSpacing.xl,
      ),
      children: [
        TripDriveFolderCard(look: plan.look, name: name, status: status),
        const SizedBox(height: AmaterasuBlockStack.gap),
        AmaterasuButton.primary(
          key: const Key('drive-folder-primary'),
          icon: _iconOf(plan.primary),
          label: _labelOf(l10n, plan.primary),
          onPressed: run(plan.primary),
        ),
        if (!canManage) ...[
          const SizedBox(height: AmaterasuSpacing.sm),
          Text(
            l10n.tripDriveFolderReadOnly,
            key: const Key('drive-folder-read-only'),
            style: const TextStyle(color: AmaterasuColors.textSecondary),
          ),
        ],
        for (final a in plan.rows) ...[
          const SizedBox(height: AmaterasuSpacing.cardGap),
          AmaterasuSettingsCard(
            key: Key('drive-folder-row-${a.name}'),
            icon: _iconOf(a),
            title: _labelOf(l10n, a),
            subtitle: a == TripDriveFolderAction.verify
                ? l10n.tripDriveFolderCheckHint
                : l10n.tripDriveFolderChangeHint,
            onTap: run(a) ?? () {},
            enabled: run(a) != null,
          ),
        ],
        // Giro 12 (B): the organiser shares the folder.
        if (google && amaterasuDrivePerTuttiEnabled && canManage) ...[
          const SizedBox(height: AmaterasuSpacing.cardGap),
          TripDriveShareCard(tripId: trip.id, archive: archive),
        ],
        const SizedBox(height: AmaterasuSpacing.lg),
        Text(
          l10n.tripDriveFolderYoursTitle,
          style: const TextStyle(
            color: AmaterasuColors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AmaterasuSpacing.xs),
        Text(
          l10n.tripDriveFolderYoursBody,
          style: const TextStyle(color: AmaterasuColors.textSecondary),
        ),
      ],
    );
  }

  IconData _iconOf(TripDriveFolderAction a) => switch (a) {
    TripDriveFolderAction.open => Icons.open_in_new_rounded,
    TripDriveFolderAction.reconnect => Icons.sync_rounded,
    TripDriveFolderAction.choose => Icons.add_to_drive_rounded,
    TripDriveFolderAction.verify => Icons.fact_check_rounded,
    TripDriveFolderAction.change => Icons.drive_file_move_rounded,
  };

  String _labelOf(AppLocalizations l10n, TripDriveFolderAction a) =>
      switch (a) {
        TripDriveFolderAction.open => l10n.tripDriveFolderOpen,
        TripDriveFolderAction.reconnect => l10n.tripDriveFolderReconnect,
        TripDriveFolderAction.choose => l10n.tripDriveFolderChoose,
        TripDriveFolderAction.verify => l10n.tripDriveFolderCheck,
        TripDriveFolderAction.change => l10n.tripDriveFolderChange,
      };
}
