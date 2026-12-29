// Editor dell'Itinerario, i blocchi: Cosa, Quando, Dove e "Com'è andata
// davvero" (giro 20, D27: solo dal giorno della voce in poi). L'ora si
// scrive a mano o si sceglie con l'orologio (D26).

part of 'trip_itinerary_editor.dart';

extension _EditorBlocks on _EditorState {
  bool get _freeDay => widget.item.kind == TripItineraryKind.freeDay;

  /// A new item made in steps: every block open.
  bool get _steps => amaterasuPuntiMinoriEnabled && widget.isNew;

  Widget? _pick(TextEditingController c, String key) =>
      !amaterasuPuntiMinoriEnabled
      ? null
      : TripItineraryTimePick(
          key: Key(key),
          controller: c,
          onPicked: () => _set(() => _timeError = _endError = null),
        );

  TripSectionBlock _what(AppLocalizations l10n) => TripSectionBlock(
    missing: _steps && _title.text.trim().isEmpty
        ? l10n.sectionsErrRequired(l10n.itineraryFieldTitle)
        : null,
    title: l10n.itineraryBlockWhat,
    icon: Icons.edit_note_rounded,
    children: [
      TextField(
        key: const Key('itinerary-edit-title'),
        controller: _title,
        onChanged: (_) => _set(() {}),
        decoration: InputDecoration(labelText: l10n.itineraryFieldTitle),
      ),
      TextField(
        controller: _note,
        decoration: InputDecoration(labelText: l10n.itineraryFieldNote),
      ),
    ],
  );

  TripSectionBlock _when(AppLocalizations l10n) => TripSectionBlock(
    title: l10n.itineraryBlockWhen,
    icon: (amaterasuRoundedIconsEnabled
        ? Icons.schedule_rounded
        : Icons.schedule_outlined),
    initiallyOpen: _steps,
    forceOpen: _timeError != null || _endError != null,
    children: [
      if (widget.datesFromElement)
        Text(
          l10n.itineraryDatesFromElement,
          key: const Key('itinerary-edit-dates-from-element'),
        )
      else ...[
        if (amaterasuGiorniDataEnabled)
          TripDayPills(
            keyPrefix: 'itinerary-edit-day',
            days: widget.days,
            selected: _day,
            onSelected: (d) => _set(() => _day = d ?? _day),
          )
        else
          TripSectionChoices<DateTime>(
            keyPrefix: 'itinerary-edit-day',
            values: widget.days,
            codeOf: (d) => '${widget.days.indexOf(d) + 1}',
            labelOf: (d) => AmaterasuDates.day(context, d),
            selected: _day,
            onChanged: (d) => _set(() => _day = d ?? _day),
          ),
        if (!_freeDay)
          TextField(
            key: const Key('itinerary-edit-time'),
            controller: _time,
            onChanged: (_) =>
                _timeError == null ? null : _set(() => _timeError = null),
            decoration: InputDecoration(
              errorText: _timeError,
              suffixIcon: _pick(_time, 'itinerary-edit-time-pick'),
              labelText: amaterasuPiccoli2Enabled
                  ? l10n.itineraryFieldTimeK
                  : l10n.itineraryFieldTime,
            ),
          ),
        if (!_freeDay)
          TextField(
            key: const Key('itinerary-edit-end'),
            controller: _end,
            onChanged: (_) =>
                _endError == null ? null : _set(() => _endError = null),
            decoration: InputDecoration(
              errorText: _endError,
              suffixIcon: _pick(_end, 'itinerary-edit-end-pick'),
              labelText: amaterasuPiccoli2Enabled
                  ? l10n.itineraryFieldEndTimeK
                  : l10n.itineraryFieldEndTime,
            ),
          ),
      ],
    ],
  );

  TripSectionBlock _where(AppLocalizations l10n) => TripSectionBlock(
    title: l10n.itineraryBlockWhere,
    icon: (amaterasuRoundedIconsEnabled
        ? Icons.place_rounded
        : Icons.place_outlined),
    initiallyOpen: _steps,
    children: [
      TextField(
        key: const Key('itinerary-edit-zone'),
        controller: _zone,
        decoration: InputDecoration(labelText: l10n.itineraryFieldZone),
      ),
    ],
  );

  TripSectionBlock _actualBlock(AppLocalizations l10n) => TripSectionBlock(
    title: amaterasuPuntiMinoriEnabled
        ? l10n.itineraryBlockActualReal
        : l10n.itineraryBlockActual,
    icon: Icons.swap_horiz_rounded,
    initiallyOpen: _steps,
    children: [
      TextField(
        key: const Key('itinerary-edit-actual'),
        controller: _actual,
        decoration: InputDecoration(labelText: l10n.itineraryFieldActual),
      ),
      const SizedBox(height: AmaterasuSpacing.sm),
      if (_actualIds.$2 != null)
        Align(
          alignment: Alignment.centerLeft,
          child: InputChip(
            key: const Key('itinerary-edit-actual-ref'),
            avatar: Icon(_actualIds.$1?.icon ?? Icons.link_rounded, size: 16),
            label: Text(_actualName ?? l10n.itineraryActualLinked),
            onDeleted: () => _set(() => _actualIds = (null, null)),
          ),
        )
      else if (widget.catalog.isNotEmpty)
        Align(
          alignment: Alignment.centerLeft,
          child: AmaterasuButton.tertiary(
            key: const Key('itinerary-edit-actual-link'),
            icon: Icons.link_rounded,
            label: l10n.itineraryActualLink,
            onPressed: () async {
              final c = await pickTripItineraryActual(context, widget.catalog);
              if (c != null) {
                _set(() => _actualIds = (c.section, c.refId));
              }
            },
          ),
        ),
    ],
  );

  Widget _buttons(AppLocalizations l10n) => Wrap(
    alignment: WrapAlignment.end,
    spacing: 8,
    children: [
      AmaterasuButton.tertiary(
        label: l10n.itineraryCancel,
        onPressed: () => Navigator.pop(context),
      ),
      AmaterasuButton.primary(
        key: const Key('itinerary-edit-save'),
        label: l10n.itinerarySave,
        // The title is required (rules).
        onPressed: _title.text.trim().isEmpty ? null : _save,
      ),
    ],
  );
}
