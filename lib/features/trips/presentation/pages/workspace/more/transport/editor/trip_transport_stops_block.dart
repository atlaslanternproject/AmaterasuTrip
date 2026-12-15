// Blocco "Scali" dell'editor dei trasporti (1.75.0): a tendina, chiuso se
// non ci sono scali; fino a 3, ognuno con luogo (ricerca Google comune),
// arrivo e ripartenza (giorno e ora facoltativi) e il cestino per toglierlo.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/inputs/amaterasu_fold_section.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/destination/services/destination_places_service.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_pickers.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_place_field.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_stop.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

/// Editable copy of one [TripTransportStop].
class TripTransportStopDraft {
  TripTransportStopDraft([TripTransportStop stop = const TripTransportStop()])
    : place = TripSectionPlaceDraft(stop.place),
      arrivalDate = stop.arrivalDate,
      arrivalTime = stop.arrivalTime,
      departureDate = stop.departureDate,
      departureTime = stop.departureTime,
      zone = stop.zone;

  final TripSectionPlaceDraft place;
  DateTime? arrivalDate, departureDate;
  String? arrivalTime, departureTime;
  final String? zone;

  TripTransportStop toStop() => TripTransportStop(
    place: place.toPlace(),
    arrivalDate: arrivalDate,
    arrivalTime: arrivalTime,
    departureDate: departureDate,
    departureTime: departureTime,
    zone: zone,
  );

  void dispose() => place.dispose();
}

class TripTransportStopsBlock extends StatelessWidget {
  const TripTransportStopsBlock({
    super.key,
    required this.stops,
    required this.places,
    required this.firstDay,
    required this.onChanged,
  });

  /// Changed in place; [onChanged] redraws the editor.
  final List<TripTransportStopDraft> stops;
  final DestinationPlacesService places;

  /// Day the pickers start from (the departure day).
  final DateTime firstDay;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AmaterasuFoldSection(
      key: const Key('transport-stops'),
      title: l10n.transportStops,
      icon: Icons.more_horiz_rounded,
      summary: stops.isEmpty
          ? l10n.transportStopsNone
          : stops
                .map((s) => s.place.name.text.trim())
                .where((n) => n.isNotEmpty)
                .join(' · '),
      initiallyOpen: stops.isNotEmpty,
      children: [
        for (final (i, s) in stops.indexed) ...[
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.transportStopNumber(i + 1),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              IconButton(
                key: Key('transport-stop-remove-$i'),
                tooltip: l10n.transportStopRemove,
                icon: const Icon(Icons.delete_outline_rounded),
                onPressed: () {
                  stops.removeAt(i).dispose();
                  onChanged();
                },
              ),
            ],
          ),
          TripSectionPlaceField(
            keyPrefix: 'transport-stop-$i',
            label: l10n.transportStopPlace,
            draft: s.place,
            places: places,
            onChanged: onChanged,
          ),
          TripSectionDayButton(
            fieldKey: 'transport-stop-$i-arrival-day',
            label: l10n.transportArrivalDay,
            value: s.arrivalDate,
            initial: firstDay,
            onChanged: (d) => _set(() => s.arrivalDate = d),
            onClear: () => _set(() => s.arrivalDate = null),
          ),
          TripSectionTimeButton(
            fieldKey: 'transport-stop-$i-arrival-time',
            label: l10n.transportArrivalTime,
            value: s.arrivalTime,
            onChanged: (t) => _set(() => s.arrivalTime = t),
          ),
          TripSectionDayButton(
            fieldKey: 'transport-stop-$i-departure-day',
            label: l10n.transportDepartureDay,
            value: s.departureDate,
            initial: s.arrivalDate ?? firstDay,
            onChanged: (d) => _set(() => s.departureDate = d),
            onClear: () => _set(() => s.departureDate = null),
          ),
          TripSectionTimeButton(
            fieldKey: 'transport-stop-$i-departure-time',
            label: l10n.transportDepartureTime,
            value: s.departureTime,
            onChanged: (t) => _set(() => s.departureTime = t),
          ),
          const SizedBox(height: AmaterasuSpacing.sm2),
        ],
        if (stops.length < TripTransportStop.max)
          AmaterasuButton.tertiary(
            key: const Key('transport-stop-add'),
            icon: Icons.add_rounded,
            label: l10n.transportStopAdd,
            onPressed: () {
              stops.add(TripTransportStopDraft());
              onChanged();
            },
          ),
      ],
    );
  }

  void _set(VoidCallback change) {
    change();
    onChanged();
  }
}
