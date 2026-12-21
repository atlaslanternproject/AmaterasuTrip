// Nuovo viaggio a 4 passi, passi 3 e 4: copertina (8 copertine pronte o
// una foto propria, che passa dal Ritaglia) e cartella Google Drive
// facoltativa con il consiglio di Hikari.

part of 'create_trip_page.dart';

extension _CreateTripStepsMore on _CreateTripPageState {
  Widget _stepCover(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TripCoverPicker(
          changePhotoLabel: l10n.createTripCoverOwn,
          localImage: _selectedCover,
          onTap: _pickOwnCover,
        ),
        const SizedBox(height: AmaterasuSpacing.sm2),
        Text(l10n.createTripCoverHint, style: _stepHintStyle),
        const SizedBox(height: AmaterasuSpacing.sm2),
        TripCoverPresetGrid(selected: _coverPreset, onSelect: _usePreset),
        // Ottavo giro: "Carica una tua foto" once (the picker has it).
        if (!amaterasuNuovoViaggioEnabled) ...[
          const SizedBox(height: AmaterasuSpacing.md),
          AmaterasuButton.secondary(
            key: const Key('create-trip-cover-own'),
            label: l10n.createTripCoverOwn,
            icon: Icons.upload_rounded,
            onPressed: _pickOwnCover,
          ),
        ],
      ],
    );
  }

  Future<void> _usePreset(AmaterasuCoverPreset preset) async {
    final file = await tripCoverPresetImage(preset);
    if (!mounted) return;
    _set(() {
      _coverPreset = preset;
      _selectedCover = file;
    });
  }

  Future<void> _pickOwnCover() async {
    final before = _selectedCover;
    await _pickCover(fromCamera: false);
    if (mounted && _selectedCover != before) {
      _set(() => _coverPreset = null);
    }
  }

  Widget _stepFolder(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AmaterasuHikariNote(text: l10n.createTripFolderHikari),
        const SizedBox(height: AmaterasuSpacing.md),
        TripCloudSelector(
          sectionLabel: amaterasuNuovoViaggioEnabled
              ? l10n.createTripStorageSectionV2
              : l10n.createTripStorageSection,
          title: l10n.createTripFolderChoose,
          subtitle: amaterasuNuovoViaggioEnabled
              ? l10n.createTripStorageSubtitleV2
              : l10n.createTripStorageSubtitle,
          configuredLabel: l10n.createTripStorageConfigured,
          selectedProvider: switch (_cloudArchiveSelection?.provider) {
            TripCloudProvider.googleDrive => l10n.tripCloudGoogleDrive,
            TripCloudProvider.oneDrive => l10n.tripCloudOneDrive,
            TripCloudProvider.dropbox => l10n.tripCloudDropbox,
            null => null,
          },
          onTap: _selectCloudProvider,
        ),
        const SizedBox(height: AmaterasuSpacing.sm2),
        Text(l10n.createTripFolderOptional, style: _stepHintStyle),
      ],
    );
  }
}
