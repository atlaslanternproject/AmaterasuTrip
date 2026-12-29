// Editor di una voce dell'Itinerario nel pannello comune (dal basso sul
// telefono, finestra su schermo largo): blocchi a tendina Cosa, Quando,
// Dove, Previsto/fatto (giro 20: a passi per una voce nuova, con il
// titolo; "Com'è andata davvero" in trip_itinerary_editor_blocks.dart); "Salva" arancio e "Annulla" testuale. Restituisce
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
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_editor_steps.dart';
import '../models/trip_itinerary_logic.dart';
import 'trip_itinerary_time_pick.dart';

part 'trip_itinerary_editor_blocks.dart';
part 'trip_itinerary_editor_save.dart';

Future<TripItineraryItem?> editTripItineraryItem(
  BuildContext context, {
  required TripItineraryItem item,
  required List<DateTime> days,
  bool datesFromElement = false,
  List<TripItineraryRef> catalog = const [],
  bool isNew = false,
}) => showAmaterasuSheet<TripItineraryItem>(
  context,
  builder: (_) => _Editor(
    isNew: isNew,
    item: item,
    days: days,
    datesFromElement: datesFromElement,
    catalog: catalog,
  ),
);

/// Giro 20 (D27): whether [day] has come (today or before).
bool tripItineraryHappened(DateTime day, DateTime now) =>
    !TripItineraryLogic.dateOnly(now).isBefore(TripItineraryLogic.dateOnly(day));

class _Editor extends StatefulWidget {
  const _Editor({
    required this.isNew,
    required this.item,
    required this.days,
    required this.datesFromElement,
    required this.catalog,
  });

  /// Elements of the trip for "Fatto invece" with an element.
  final List<TripItineraryRef> catalog;

  final TripItineraryItem item;
  final List<DateTime> days;

  /// A new free item (giro 20: steps and a title).
  final bool isNew;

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

  /// setState for the blocks in the part file.
  void _set(VoidCallback f) => setState(f);

  /// Giro 20 (D27): "Com'è andata davvero" from the day of the item on.
  bool get _happened =>
      !amaterasuPuntiMinoriEnabled ||
      widget.item.actual != null ||
      widget.item.actualRefId != null ||
      tripItineraryHappened(_day, DateTime.now());

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final blocks = [_what(l10n), _when(l10n), if (!_freeDay) _where(l10n)];
    // Giro 20 (D24, D25): a new free item has a title and is made in
    // steps like every other "Nuovo".
    if (amaterasuPuntiMinoriEnabled && widget.isNew) {
      return TripSectionEditorSteps(
        keyPrefix: 'itinerary-new',
        title: _freeDay ? l10n.itineraryAddFreeDay : l10n.itineraryAddFree,
        steps: blocks,
        stepLabels: [for (final b in blocks) b.title],
        messages: const [],
        saving: false,
        onSave: _save,
      );
    }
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
            if (amaterasuPuntiMinoriEnabled)
              Padding(
                padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm),
                child: Text(
                  l10n.itineraryEditTitle,
                  key: const Key('itinerary-edit-heading'),
                  style: const TextStyle(
                    color: AmaterasuColors.textPrimary,
                    fontSize: AmaterasuTextSize.title,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ...blocks,
            if (_happened) _actualBlock(l10n),
            const SizedBox(height: AmaterasuSpacing.sm2),
            _buttons(l10n),
          ],
        ),
      ),
    );
  }
}
