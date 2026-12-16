// Elenco degli elementi senza posizione della Mappa (si apre toccando il
// contatore): icona e nome della sezione, nome dell'elemento; un tocco
// porta alla sezione. Nessuna lettura in più: sono già nel catalogo.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_focus.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_ref.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_thumb.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

Future<void> showTripMapMissing(
  BuildContext context, {
  required String tripId,
  required List<TripItineraryRef> missing,
}) {
  final l10n = AppLocalizations.of(context)!;
  final sorted = [...missing]
    ..sort((a, b) {
      final s = a.section.index.compareTo(b.section.index);
      return s != 0 ? s : a.title.compareTo(b.title);
    });
  return showAmaterasuSheet<void>(
    context,
    builder: (sheet) => Padding(
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.md,
        AmaterasuSpacing.sm,
        AmaterasuSpacing.md,
        AmaterasuSpacing.md,
      ),
      child: SingleChildScrollView(
        child: Column(
          key: const Key('map-missing'),
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.mapMissingTitle,
              style: const TextStyle(
                color: AmaterasuColors.textPrimary,
                fontSize: AmaterasuTextSize.legacy18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AmaterasuSpacing.xs),
            Text(
              l10n.mapMissingHint,
              style: const TextStyle(
                color: AmaterasuColors.textSecondary,
                fontSize: AmaterasuTextSize.bodySmall,
              ),
            ),
            const SizedBox(height: AmaterasuSpacing.sm),
            for (final r in sorted)
              ListTile(
                key: Key('map-missing-${r.section.name}-${r.refId}'),
                contentPadding: EdgeInsets.zero,
                leading: TripItineraryThumb(icon: r.section.icon, size: 40),
                title: Text(
                  r.title,
                  style: const TextStyle(color: AmaterasuColors.textPrimary),
                ),
                subtitle: Text(
                  r.section.label(l10n),
                  style: const TextStyle(color: AmaterasuColors.textMuted),
                ),
                trailing: const Icon(
                  Icons.chevron_right_rounded,
                  color: AmaterasuColors.textMuted,
                ),
                onTap: () {
                  Navigator.pop(sheet);
                  tripSectionGoTo(
                    context,
                    route: r.section.route(tripId, r.refId),
                    id: r.refId,
                  );
                },
              ),
          ],
        ),
      ),
    ),
  );
}
