// Viaggio in sola lettura /vedi/giappone-2027-luna-verde-42 (giro 11, J,
// 2.1.0): si apre senza account. Mostra solo quello che il server manda
// (Itinerario, Alloggi e trasporti, Bucket list scelti dall'Organizzatore),
// con le stesse righe dell'app (giro 14).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/web/amaterasu_app_ready.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/feedback/amaterasu_error_box.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_page_frame.dart';
import 'package:amaterasutrip/features/trips/providers/trip_readable_links_provider.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_list_row.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_view_lines.dart';

class TripViewPage extends ConsumerWidget {
  const TripViewPage({super.key, required this.slug});

  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 2.1.1: pagina aperta senza account, il sole di caricamento va via.
    WidgetsBinding.instance.addPostFrameCallback((_) => amaterasuAppReady());
    final l10n = AppLocalizations.of(context)!;
    final async = ref.watch(tripViewProvider(slug));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.tripViewTitle)),
      body: AmaterasuPageFrame(
        kind: AmaterasuPageKind.list,
        child: async.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Padding(
            padding: const EdgeInsets.all(AmaterasuSpacing.md),
            child: AmaterasuErrorBox(
              message: tripViewErrorText(l10n, error),
              code: tripViewErrorCode(error),
              onRetry: () => ref.invalidate(tripViewProvider(slug)),
            ),
          ),
          data: (data) => _Body(data: data, l10n: l10n),
        ),
      ),
    );
  }
}

/// Correzione 2.1.1: link inesistente, troppi tentativi (429) o rete.
String tripViewErrorText(AppLocalizations l10n, Object error) {
  final code = error is FirebaseFunctionsException ? error.code : '';
  return switch (code) {
    'not-found' || 'invalid-argument' => l10n.tripViewNotFound,
    'resource-exhausted' => l10n.readableInviteTooMany,
    _ => l10n.readableLinksError,
  };
}

/// The technical code for the error box; none for a wrong link (giro 14,
/// punto 25: "Codice: not-found" does not help anyone).
String? tripViewErrorCode(Object error) {
  if (error is! FirebaseFunctionsException) return null;
  return switch (error.code) {
    'not-found' || 'invalid-argument' => null,
    final code => code,
  };
}

class _Body extends StatelessWidget {
  const _Body({required this.data, required this.l10n});

  final Map<Object?, Object?> data;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final trip = (data['trip'] as Map<Object?, Object?>?) ?? const {};
    final locale = Localizations.localeOf(context).toLanguageTag();
    final sections = [
      (
        l10n.readableLinksPartItinerary,
        Icons.route_rounded,
        amaterasuDatiTestiEnabled
            ? tripViewItinerary(
                data['itinerary'],
                locale,
                stays: data['stays'] ?? const [],
                checkIn: l10n.itineraryPartCheckIn,
                checkOut: l10n.itineraryPartCheckOut,
              )
            : tripViewItinerary(data['itinerary'], locale),
      ),
      (
        l10n.statsPlannedStays,
        TripSearchSection.stays.icon,
        tripViewStays(data['stays'], locale),
      ),
      (
        l10n.statsPlannedTransports,
        TripSearchSection.transports.icon,
        tripViewTransports(data['transports'], locale),
      ),
      (
        l10n.readableLinksPartBucket,
        TripSearchSection.bucketList.icon,
        tripViewBucket(data['bucket']),
      ),
    ].where((s) => s.$3.isNotEmpty).toList();
    return ListView(
      key: const Key('trip-view'),
      padding: const EdgeInsets.all(AmaterasuSpacing.md),
      children: [
        Text(
          '${trip['name'] ?? ''}',
          style: const TextStyle(
            color: AmaterasuColors.textPrimary,
            fontSize: AmaterasuTextSize.title,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          [
            '${trip['destination'] ?? ''}',
            tripViewPeriod(trip['startDate'], trip['endDate'], locale),
          ].where((t) => t.trim().isNotEmpty).join(' · '),
          key: const Key('trip-view-when'),
          style: const TextStyle(color: AmaterasuColors.textSecondary),
        ),
        if (sections.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: AmaterasuSpacing.md),
            child: Text(l10n.tripViewEmpty),
          ),
        for (final (title, icon, rows) in sections) ...[
          Padding(
            padding: const EdgeInsets.only(
              top: AmaterasuSpacing.lg,
              bottom: AmaterasuSpacing.sm,
            ),
            child: Text(
              title,
              style: const TextStyle(
                color: AmaterasuColors.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          // Giro 14 (punto 26): the same rows as the app's Elenco view.
          for (final (i, row) in rows.indexed)
            Padding(
              padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm),
              child: TripSectionListRow(
                keyPrefix: 'trip-view',
                id: '$title-$i',
                leading: Icon(
                  icon,
                  size: 20,
                  color: AmaterasuColors.accentBudget,
                ),
                title: row.title,
                subtitle: row.subtitle,
              ),
            ),
        ],
      ],
    );
  }
}
