// Parte di trip_restaurant_editor.dart: campo di testo dell'editor e
// blocco stato (con voto e nota quando è "provato"), cucina e prezzo.

// ignore_for_file: invalid_use_of_protected_member
part of 'trip_restaurant_editor.dart';

extension _TripRestaurantEditorParts on _TripRestaurantEditorState {
  Widget _text(
    String key,
    TextEditingController c,
    String label, {
    int max = 120,
    TextInputType? type,
    int lines = 1,
  }) => TextField(
    key: Key('restaurant-$key'),
    controller: c,
    maxLength: max,
    keyboardType: type,
    minLines: lines,
    maxLines: lines == 1 ? 1 : lines + 3,
    decoration: InputDecoration(labelText: label),
  );

  Widget _kindBlock(AppLocalizations l10n, TripRestaurantDraft d) =>
      TripSectionBlock(
        title: l10n.restaurantBlockKind,
        detail: true,
        icon: (amaterasuRoundedIconsEnabled
            ? Icons.ramen_dining_rounded
            : Icons.ramen_dining_outlined),
        children: [
          TripSectionChoices<TripRestaurantStatus>(
            keyPrefix: 'restaurant-status',
            values: TripRestaurantStatus.values,
            codeOf: (s) => s.code,
            labelOf: (s) => TripRestaurantLabels.status(s, l10n),
            selected: d.status,
            onChanged: (s) => setState(() => d.status = s ?? d.status),
          ),
          if (d.status == TripRestaurantStatus.tried) ...[
            const SizedBox(height: AmaterasuSpacing.sm2),
            Text(l10n.restaurantTriedRating),
            const SizedBox(height: AmaterasuSpacing.legacy6),
            TripSectionChoices<int>(
              keyPrefix: 'restaurant-rating',
              values: const [1, 2, 3, 4, 5],
              codeOf: (r) => '$r',
              labelOf: tripSectionStars,
              selected: d.triedRating,
              allowNone: true,
              onChanged: (r) => setState(() => d.triedRating = r),
            ),
            const SizedBox(height: AmaterasuSpacing.sm),
            _text(
              'tried-note',
              d.triedNote,
              l10n.restaurantTriedNote,
              max: TripRestaurantCodec.triedNoteMax,
              lines: 2,
            ),
          ],
          const SizedBox(height: AmaterasuSpacing.sm),
          _text('cuisine', d.cuisine, l10n.restaurantCuisine),
          TripSectionChoices<int>(
            keyPrefix: 'restaurant-price',
            values: const [1, 2, 3, 4],
            codeOf: (p) => '$p',
            labelOf: TripRestaurantLabels.price,
            selected: d.priceLevel,
            allowNone: true,
            onChanged: (p) => setState(() => d.priceLevel = p),
          ),
        ],
      );

  Widget _reservationBlock(AppLocalizations l10n, TripRestaurantDraft d) =>
      TripSectionBlock(
        title: l10n.restaurantBlockReservation,
        summary: _whenSummary(d),
        detail: true,
        icon: (amaterasuRoundedIconsEnabled
            ? Icons.event_seat_rounded
            : Icons.event_seat_outlined),
        children: [
          TripSectionDayButton(
            fieldKey: 'restaurant-day',
            label: l10n.reservationDay,
            value: d.reservationDate,
            onChanged: (v) => setState(() => d.reservationDate = v),
            onClear: () => setState(() => d.reservationDate = null),
          ),
          TripSectionTimeButton(
            fieldKey: 'restaurant-time',
            label: l10n.reservationTime,
            value: d.reservationTime,
            onChanged: (v) => setState(() => d.reservationTime = v),
          ),
          AmaterasuZoneField(
            keyPrefix: 'restaurant',
            label: l10n.zoneLabel,
            value: d.zone,
            onChanged: (v) => setState(() => d.zone = v),
          ),
          _text(
            'party',
            d.partySize,
            l10n.restaurantParty,
            max: 3,
            type: TextInputType.number,
          ),
        ],
      );

  /// Riepiloghi dei blocchi chiusi in modifica (blocco D, tavola Editor).
  String? _whenSummary(TripRestaurantDraft d) {
    if (!amaterasuSectionsV2Enabled) return null;
    final day = d.reservationDate;
    if (day == null) return d.reservationTime;
    final date = MaterialLocalizations.of(context).formatShortMonthDay(day);
    final time = d.reservationTime;
    return time == null ? date : '$date · $time';
  }

  String? _costSummary(TripRestaurantDraft d) {
    if (!amaterasuSectionsV2Enabled) return null;
    final amount = d.cost.text.text.trim();
    return amount.isEmpty ? null : '$amount ${d.cost.currency}';
  }

  String? _notesSummary(TripRestaurantDraft d) {
    if (!amaterasuSectionsV2Enabled) return null;
    final text = d.notes.text.trim().replaceAll('\n', ' ');
    if (text.isEmpty) return null;
    return text.length > 60 ? '${text.substring(0, 60)}…' : text;
  }
}
