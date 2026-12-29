// Blocchi dell'editor di un ricordo: Album (nome e link, con il link
// pulito e l'errore sotto il campo) e Diario (giorno, stelle, momento,
// luogo, testo).

part of 'trip_memory_editor.dart';

extension _TripMemoryEditorBlocks on _TripMemoryEditorState {
  Widget _field(
    String key,
    TextEditingController c,
    String label,
    int max, {
    int lines = 1,
    String? error,
  }) => TextField(
    key: Key('memory-$key'),
    controller: c,
    maxLength: max,
    minLines: lines,
    maxLines: lines == 1 ? 1 : lines + 6,
    onChanged: error == null && key != 'url' ? null : (_) => _refresh(),
    decoration: InputDecoration(labelText: label, errorText: error),
  );

  Widget _albumBlock(AppLocalizations l10n) => TripSectionBlock(
    title: l10n.memoryAlbum,
    icon: (amaterasuRoundedIconsEnabled
        ? Icons.photo_library_rounded
        : Icons.photo_library_outlined),
    forceOpen: true,
    children: [
      _field('title', _title, l10n.memoryAlbumName, 200),
      _field(
        'url',
        _url,
        l10n.memoryAlbumLink,
        2048,
        error: amaterasuLinkError(_url.text, l10n),
      ),
      Text(l10n.memoryAlbumHint),
    ],
  );

  Widget _diaryBlock(AppLocalizations l10n) => TripSectionBlock(
    title: l10n.memoryDiary,
    icon: Icons.edit_note_rounded,
    children: [
      TripSectionDayButton(
        fieldKey: 'memory-day',
        label: l10n.memoryDay,
        value: _date,
        onChanged: (d) => _setDate(d),
      ),
      const SizedBox(height: AmaterasuSpacing.sm),
      Text(l10n.memoryRating),
      TripSectionChoices<int>(
        keyPrefix: 'memory-rating',
        values: const [1, 2, 3, 4, 5],
        codeOf: (r) => '$r',
        labelOf: tripSectionStars,
        selected: _rating,
        allowNone: true,
        onChanged: (r) => _setRating(r),
      ),
      _field('moment', _moment, l10n.memoryMoment, 300),
      if (widget.places case final places?)
        TripSectionPlaceField(
          keyPrefix: 'memory-place',
          label: l10n.memoryPlace,
          draft: _place,
          places: places,
          onChanged: _refresh,
        ),
      _field('text', _text, l10n.memoryText, 10000, lines: 4),
    ],
  );
}
