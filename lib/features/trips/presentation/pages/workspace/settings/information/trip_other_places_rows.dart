// Giro 20 (punto 10): in Informazioni le altre città del viaggio, sotto la
// destinazione. Si tolgono (con conferma) e se ne aggiunge un'altra con la
// stessa pagina di ricerca del Nuovo viaggio. Solo l'Organizzatore.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/models/trip_places.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/destination/models/trip_destination.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/destination/trip_destination_page.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripOtherPlacesRows extends ConsumerWidget {
  const TripOtherPlacesRows({super.key, required this.trip});

  final Trip trip;

  List<String> get _others => trip.destinationData?.otherPlaces ?? const [];

  Future<void> _save(BuildContext context, WidgetRef ref, List<String> next) =>
      ref
          .read(tripRepositoryProvider)
          .updateTripOtherPlaces(trip.id, next)
          .catchError((Object _) {
            if (context.mounted) {
              showAmaterasuMessage(
                context,
                AppLocalizations.of(context)!.tripInformationUpdateError,
              );
            }
          });

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final place = await Navigator.of(context).push<TripDestination>(
      MaterialPageRoute(
        builder: (_) =>
            TripDestinationPage(citiesOnly: amaterasuModuliChiariEnabled),
      ),
    );
    if (place == null || !context.mounted) return;
    final city = tripPlaceCity(place.label);
    final known = tripPlaceLabels(trip).map(tripPlaceCity);
    if (known.any((k) => amaterasuSameCity(k, city))) return;
    await _save(context, ref, [..._others, place.label]);
  }

  Future<void> _remove(BuildContext context, WidgetRef ref, String p) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await confirmAmaterasuAction(
      context,
      title: l10n.tripInformationRemoveCityTitle(tripPlaceCity(p)),
      body: l10n.tripInformationRemoveCityBody,
      confirmLabel: l10n.createTripRemoveCity,
      destructive: true,
      icon: Icons.location_off_rounded,
      keyPrefix: 'trip-info-city-remove',
    );
    if (!ok || !context.mounted) return;
    await _save(context, ref, [..._others]..remove(p));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (i, p) in _others.indexed)
          Padding(
            key: Key('trip-info-city-$i'),
            padding: const EdgeInsets.fromLTRB(
              AmaterasuSpacing.legacy18,
              AmaterasuSpacing.sm,
              AmaterasuSpacing.sm,
              AmaterasuSpacing.sm,
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.add_location_alt_rounded,
                  color: AmaterasuColors.textSecondary,
                  size: 22,
                ),
                const SizedBox(width: AmaterasuSpacing.legacy14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.tripInformationOtherCity,
                        style: const TextStyle(
                          color: AmaterasuColors.textSecondary,
                          fontSize: AmaterasuTextSize.label,
                        ),
                      ),
                      Text(
                        p,
                        style: const TextStyle(
                          color: AmaterasuColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  key: Key('trip-info-city-remove-$i'),
                  tooltip: l10n.createTripRemoveCity,
                  icon: const Icon(Icons.close_rounded),
                  color: AmaterasuColors.textSecondary,
                  onPressed: () => _remove(context, ref, p),
                ),
              ],
            ),
          ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AmaterasuSpacing.sm2),
          child: TextButton.icon(
            key: const Key('trip-info-city-add'),
            onPressed: () => _add(context, ref),
            icon: const Icon(Icons.add_rounded),
            label: Text(l10n.createTripAddCity),
          ),
        ),
      ],
    );
  }
}
