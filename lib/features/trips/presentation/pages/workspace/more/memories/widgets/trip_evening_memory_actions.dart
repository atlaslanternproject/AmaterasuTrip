// Ricordo della sera: i pulsanti in fondo al pannello (collega l'album,
// Salva il ricordo, Annulla). L'album si apre sopra il pannello, così il
// testo già scritto resta (giro 20, punto 54).

part of 'trip_evening_memory_sheet.dart';

extension _EveningActions on _EveningState {
  List<Widget> _actions(AppLocalizations l10n) => [
    const SizedBox(height: AmaterasuSpacing.sm),
    TripMemoriesLinkAlbumButton(
      tripId: widget.tripId,
      onPressed: () => showTripMemoryEditor(
        context,
        ref,
        tripId: widget.tripId,
        today: widget.today,
        album: true,
      ),
    ),
    const SizedBox(height: AmaterasuSpacing.md),
    AmaterasuButton.primary(
      key: const Key('evening-save'),
      label: l10n.memoryEveningSave,
      onPressed: _saving ? null : _save,
    ),
    const SizedBox(height: AmaterasuSpacing.sm),
    AmaterasuButton.tertiary(
      key: const Key('evening-cancel'),
      label: l10n.sectionsCancel,
      onPressed: _saving ? null : () => Navigator.pop(context),
    ),
  ];
}
