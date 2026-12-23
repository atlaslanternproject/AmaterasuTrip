// Riga sotto il titolo degli Alloggi ("4 alloggi · 14 notti coperte"),
// spostata qui dalla pagina nel settimo giro senza cambiamenti.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_dates.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stays_gaps.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// "4 alloggi · 14 notti coperte" (solo con amaterasuSectionsV2Enabled).
String? tripHotelsSummary(
  AppLocalizations l10n,
  List<TripStay>? stays,
  TripStaysTripInfo? trip,
  Set<DateTime> transit,
) {
  if (!amaterasuSectionsV2Enabled || stays == null || stays.isEmpty) {
    return null;
  }
  final active = stays.where((s) => s.isActive).length;
  if (trip == null) return l10n.sectionsSummaryStays(active, 0);
  final total = TripStayDates.nights(trip.start, trip.end);
  final gaps = TripStaysGaps.uncoveredNights(
    stays,
    trip.start,
    trip.end,
    inTransit: transit,
  );
  final covered = (total - gaps.length).clamp(0, total);
  return l10n.sectionsSummaryStays(active, covered);
}
