// Viaggio in sola lettura /vedi/giappone-2027-luna-verde-42 (giro 11, J,
// 2.1.0): si apre senza account. Mostra solo quello che il server manda
// (Itinerario, Alloggi e trasporti, Bucket list scelti dall'Organizzatore).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/feedback/amaterasu_error_box.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_page_frame.dart';
import 'package:amaterasutrip/features/trips/providers/trip_readable_links_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_view_lines.dart';

class TripViewPage extends ConsumerWidget {
  const TripViewPage({super.key, required this.slug});

  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final async = ref.watch(tripViewProvider(slug));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.tripViewTitle)),
      body: AmaterasuPageFrame(
        kind: AmaterasuPageKind.list,
        child: async.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) => Padding(
            padding: const EdgeInsets.all(AmaterasuSpacing.md),
            child: AmaterasuErrorBox(message: l10n.tripViewNotFound),
          ),
          data: (data) => _Body(data: data, l10n: l10n),
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.data, required this.l10n});

  final Map<Object?, Object?> data;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final trip = (data['trip'] as Map<Object?, Object?>?) ?? const {};
    final sections = [
      (l10n.readableLinksPartItinerary, tripViewItinerary(data['itinerary'])),
      (l10n.statsPlannedStays, tripViewStays(data['stays'])),
      (l10n.statsPlannedTransports, tripViewTransports(data['transports'])),
      (l10n.readableLinksPartBucket, tripViewBucket(data['bucket'])),
    ].where((s) => s.$2.isNotEmpty).toList();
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
            '${tripViewDay(trip['startDate'])} → ${tripViewDay(trip['endDate'])}',
          ].where((t) => t.trim().isNotEmpty).join(' · '),
          style: const TextStyle(color: AmaterasuColors.textSecondary),
        ),
        if (sections.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: AmaterasuSpacing.md),
            child: Text(l10n.tripViewEmpty),
          ),
        for (final (title, lines) in sections) ...[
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
          for (final line in lines)
            Padding(
              padding: const EdgeInsets.only(bottom: AmaterasuSpacing.xs),
              child: Text(
                line,
                style: const TextStyle(color: AmaterasuColors.textPrimary),
              ),
            ),
        ],
      ],
    );
  }
}
