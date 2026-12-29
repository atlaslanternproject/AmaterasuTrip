// Blocchi dell'editor di un ricordo: Album (nome e link, con il link
// pulito e l'errore sotto il campo) e Diario (giorno, stelle, momento,
// luogo, testo).
// ignore_for_file: invalid_use_of_protected_member

part of 'trip_memory_editor.dart';

extension _TripMemoryEditorBlocks on _TripMemoryEditorState {
  void _refresh() => setState(() {});
  void _setDate(DateTime? d) => setState(() => _date = d);
  void _setRating(int? r) => setState(() => _rating = r);

  /// Day of the Drive subfolder `Ricordi/AAAA-MM-GG` (blocco H).
  DateTime get _memoryDay =>
      _date ?? DateUtils.dateOnly(widget.today ?? DateTime.now());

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

  /// Giro 20 (punto 55): the album is a Drive folder: its readable name.
  String? _folderName(AppLocalizations l10n) {
    final name = amaterasuUsaCartellaEnabled
        ? AmaterasuWebLink.driveFolderName(_url.text)
        : null;
    if (name == null) return null;
    return tripSectionFolderName(name, l10n);
  }

  Widget _albumBlock(AppLocalizations l10n) => TripSectionBlock(
    title: l10n.memoryAlbum,
    icon: (amaterasuRoundedIconsEnabled
        ? Icons.photo_library_rounded
        : Icons.photo_library_outlined),
    forceOpen: true,
    children: [
      _field('title', _title, l10n.memoryAlbumName, 200),
      if (_folderName(l10n) case final name?)
        InputDecorator(
          key: const Key('memory-url-folder'),
          decoration: InputDecoration(
            labelText: l10n.memoryAlbumLink,
            prefixIcon: const Icon(Icons.folder_shared_rounded),
            suffixIcon: IconButton(
              key: const Key('memory-url-clear'),
              tooltip: l10n.commonLinkRemove,
              icon: const Icon(Icons.close_rounded),
              onPressed: () {
                _url.clear();
                _refresh();
              },
            ),
          ),
          child: Text(name),
        )
      else
        _field(
          'url',
          _url,
          l10n.memoryAlbumLink,
          2048,
          error: amaterasuLinkError(_url.text, l10n),
        ),
      TripDriveUseFolderButton(
        tripId: widget.tripId,
        keyPrefix: 'memory-album',
        path: () => const ['Ricordi'],
        links: () => [if (_url.text.trim().isNotEmpty) _url.text],
        onLink: (link) {
          _url.text = link;
          if (_title.text.trim().isEmpty) {
            _title.text = l10n.memoryAlbumDefaultName;
          }
          _refresh();
          return true;
        },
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
