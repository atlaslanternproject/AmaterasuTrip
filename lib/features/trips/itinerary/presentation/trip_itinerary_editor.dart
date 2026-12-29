// Editor di una voce dell'Itinerario nel pannello comune (dal basso sul
// telefono, finestra su schermo largo): blocchi a tendina Cosa, Quando,
// Dove, Previsto/fatto; "Salva" arancio e "Annulla" testuale. Restituisce
// la voce cambiata; "Salva" resta spento finché manca il titolo.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/format/amaterasu_time_text.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_block.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_chips.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import '../models/trip_itinerary_item.dart';
import '../models/trip_itinerary_ref.dart';
import 'trip_itinerary_actual_pick.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'trip_day_pills.dart';

Future<TripItineraryItem?> editTripItineraryItem(
  BuildContext context, {
  required TripItineraryItem item,
  required List<DateTime> days,
  bool datesFromElement = false,
  List<TripItineraryRef> catalog = const [],
}) => showAmaterasuSheet<TripItineraryItem>(
  context,
  builder: (_) => _Editor(
    item: item,
    days: days,
    datesFromElement: datesFromElement,
    catalog: catalog,
  ),
);

class _Editor extends StatefulWidget {
  const _Editor({
    required this.item,
    required this.days,
    required this.datesFromElement,
    required this.catalog,
  });

  /// Elements of the trip for "Fatto invece" with an element.
  final List<TripItineraryRef> catalog;

  final TripItineraryItem item;
  final List<DateTime> days;

  /// Day and time are read from the linked element: changed there.
  final bool datesFromElement;

  @override
  State<_Editor> createState() => _EditorState();
}

class _EditorState extends State<_Editor> {
  late final _title = TextEditingController(text: widget.item.title);
  late final _time = TextEditingController(text: widget.item.time ?? '');
  late final _end = TextEditingController(text: widget.item.endTime ?? '');
  late final _zone = TextEditingController(text: widget.item.zone ?? '');
  late final _note = TextEditingController(text: widget.item.note ?? '');
  late final _actual = TextEditingController(text: widget.item.actual ?? '');

  /// "Fatto invece" with an element: section and id (kept even when the
  /// element is not in the catalog), with its name when known.
  late (TripSearchSection?, String?) _actualIds = (
    widget.item.actualSection,
    widget.item.actualRefId,
  );

  String? get _actualName => widget.catalog
      .where((c) => c.section == _actualIds.$1 && c.refId == _actualIds.$2)
      .firstOrNull
      ?.title;
  late DateTime _day = widget.item.day;

  static final _hhmm = RegExp(r'^([01]\d|2[0-3]):[0-5]\d$');

  /// Before giro 20: a wrong time was dropped without a word.
  static String? _old(TextEditingController c) =>
      _hhmm.hasMatch(c.text.trim()) ? c.text.trim() : null;

  /// Giro 20 (punto 9): errors under the time fields (null: fine).
  String? _timeError, _endError;

  @override
  void dispose() {
    for (final c in [_title, _time, _end, _zone, _note, _actual]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _text(TextEditingController c) =>
      c.text.trim().isEmpty ? null : c.text.trim();

  /// Both times as "HH:MM"; null (and the errors shown) when wrong.
  ({String? time, String? end})? _times(AppLocalizations l10n) {
    final start = AmaterasuTimeText.of(_time.text);
    final end = AmaterasuTimeText.of(_end.text);
    String? time, until, timeError, endError;
    switch (start) {
      case AmaterasuTimeBad():
        timeError = l10n.itineraryTimeBad;
      case AmaterasuTimeOk(:final value):
        time = value;
      case AmaterasuTimeEmpty():
        break;
    }
    switch (end) {
      case AmaterasuTimeBad():
        endError = l10n.itineraryTimeBad;
      case AmaterasuTimeOk(:final value):
        until = value;
        if (start is AmaterasuTimeEmpty) {
          endError = l10n.itineraryEndWithoutStart;
        } else if (time != null && value.compareTo(time) < 0) {
          endError = l10n.itineraryEndBeforeStart;
        }
      case AmaterasuTimeEmpty():
        break;
    }
    setState(() {
      _timeError = timeError;
      _endError = endError;
    });
    if (timeError != null || endError != null) return null;
    return (time: time, end: until);
  }

  void _save() {
    final i = widget.item;
    final times = amaterasuOreScritteEnabled
        ? _times(AppLocalizations.of(context)!)
        : (time: _old(_time), end: _old(_end));
    if (times == null) return;
    final place = i.place;
    final zone = _text(_zone);
    Navigator.pop(
      context,
      i.copyWith(
        title: _text(_title) ?? i.title,
        day: _day,
        time: () => times.time,
        endTime: () => times.end,
        note: () => _text(_note),
        actual: () => _text(_actual),
        actualRef: () => _actualIds,
        place: () => place == null && zone == null
            ? null
            : TripItineraryPlace(
                name: place?.name ?? (_text(_title) ?? i.title),
                latitude: place?.latitude,
                longitude: place?.longitude,
                zone: zone,
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final freeDay = widget.item.kind == TripItineraryKind.freeDay;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.md,
        AmaterasuSpacing.sm,
        AmaterasuSpacing.md,
        AmaterasuSpacing.md,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TripSectionBlock(
              title: l10n.itineraryBlockWhat,
              icon: Icons.edit_note_rounded,
              children: [
                TextField(
                  key: const Key('itinerary-edit-title'),
                  controller: _title,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    labelText: l10n.itineraryFieldTitle,
                  ),
                ),
                TextField(
                  controller: _note,
                  decoration: InputDecoration(
                    labelText: l10n.itineraryFieldNote,
                  ),
                ),
              ],
            ),
            TripSectionBlock(
              title: l10n.itineraryBlockWhen,
              icon: (amaterasuRoundedIconsEnabled
                  ? Icons.schedule_rounded
                  : Icons.schedule_outlined),
              initiallyOpen: false,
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
                      onSelected: (d) => setState(() => _day = d ?? _day),
                    )
                  else
                    TripSectionChoices<DateTime>(
                      keyPrefix: 'itinerary-edit-day',
                      values: widget.days,
                      codeOf: (d) => '${widget.days.indexOf(d) + 1}',
                      labelOf: (d) => AmaterasuDates.day(context, d),
                      selected: _day,
                      onChanged: (d) => setState(() => _day = d ?? _day),
                    ),
                  if (!freeDay)
                    TextField(
                      key: const Key('itinerary-edit-time'),
                      controller: _time,
                      onChanged: (_) => _timeError == null
                          ? null
                          : setState(() => _timeError = null),
                      decoration: InputDecoration(
                        errorText: _timeError,
                        labelText: amaterasuPiccoli2Enabled
                            ? l10n.itineraryFieldTimeK
                            : l10n.itineraryFieldTime,
                      ),
                    ),
                  if (!freeDay)
                    TextField(
                      key: const Key('itinerary-edit-end'),
                      controller: _end,
                      onChanged: (_) => _endError == null
                          ? null
                          : setState(() => _endError = null),
                      decoration: InputDecoration(
                        errorText: _endError,
                        labelText: amaterasuPiccoli2Enabled
                            ? l10n.itineraryFieldEndTimeK
                            : l10n.itineraryFieldEndTime,
                      ),
                    ),
                ],
              ],
            ),
            if (!freeDay)
              TripSectionBlock(
                title: l10n.itineraryBlockWhere,
                icon: (amaterasuRoundedIconsEnabled
                    ? Icons.place_rounded
                    : Icons.place_outlined),
                initiallyOpen: false,
                children: [
                  TextField(
                    key: const Key('itinerary-edit-zone'),
                    controller: _zone,
                    decoration: InputDecoration(
                      labelText: l10n.itineraryFieldZone,
                    ),
                  ),
                ],
              ),
            TripSectionBlock(
              title: l10n.itineraryBlockActual,
              icon: Icons.swap_horiz_rounded,
              initiallyOpen: false,
              children: [
                TextField(
                  key: const Key('itinerary-edit-actual'),
                  controller: _actual,
                  decoration: InputDecoration(
                    labelText: l10n.itineraryFieldActual,
                  ),
                ),
                const SizedBox(height: AmaterasuSpacing.sm),
                if (_actualIds.$2 != null)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: InputChip(
                      key: const Key('itinerary-edit-actual-ref'),
                      avatar: Icon(
                        _actualIds.$1?.icon ?? Icons.link_rounded,
                        size: 16,
                      ),
                      label: Text(_actualName ?? l10n.itineraryActualLinked),
                      onDeleted: () =>
                          setState(() => _actualIds = (null, null)),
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
                        final c = await pickTripItineraryActual(
                          context,
                          widget.catalog,
                        );
                        if (c != null) {
                          setState(() => _actualIds = (c.section, c.refId));
                        }
                      },
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AmaterasuSpacing.sm2),
            Wrap(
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
            ),
          ],
        ),
      ),
    );
  }
}
