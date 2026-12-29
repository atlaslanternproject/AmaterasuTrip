// Il fuso orario di "Sul posto" nella Home del viaggio: quello della voce
// di oggi, poi quello del paese se è uno solo e, dal giro 20 (punto 46),
// quello della destinazione per i paesi con più fusi (Portogallo). Anche
// chi può aggiungere dalla Home (punto 52).

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/time_zones/amaterasu_country_zone.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:amaterasutrip/features/trips/providers/trip_can_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/tools/country_info/trip_country_info_data.dart';

/// The zone for the local time, or null when it is not known.
String? tripHomeLocalZone(
  WidgetRef ref,
  String tripId, {
  required String? todayZone,
  required String? code,
  required TripCountryInfo? country,
}) {
  if (todayZone != null) return todayZone;
  final iana = country?.timeZones.where((z) => z.contains('/')).toList();
  if (iana != null && iana.length == 1) return iana.first;
  if (!amaterasuDatiTestiEnabled) return null;
  final place = ref.watch(tripProvider(tripId)).asData?.value?.destinationData;
  return amaterasuCountryZone(code ?? place?.countryCode, place?.longitude);
}

/// Giro 20 (punto 52): the Home's "add" buttons only for who may add.
bool tripHomeCanAdd(WidgetRef ref, String tripId) =>
    !amaterasuDatiTestiEnabled ||
    ref.watch(tripCanProvider((tripId, TripAction.addEdit)));
