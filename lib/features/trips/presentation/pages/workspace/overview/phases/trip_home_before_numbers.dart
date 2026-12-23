// Fase Prima come la tavola TripHome (amaterasuPhasesV2Enabled): la
// pillola "In preparazione · la fase cambia da sola con le date" e i tre
// numeri (giorni mancanti, idee in bucket, prontezza %). Le idee si
// contano con un conteggio di Firestore (una lettura, non una per idea).

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/features/trips/bucket_list/data/bucket_firestore_paths.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_home_before_data.dart';
import 'trip_home_before_ready.dart';

/// How many bucket list ideas the trip has (one count query).
final tripHomeBucketCountProvider = FutureProvider.autoDispose
    .family<int, String>((ref, tripId) async {
      final snap = await FirebaseFirestore.instance
          .collection(BucketFirestorePaths.activities(tripId))
          .count()
          .get();
      return snap.count ?? 0;
    });

class TripHomeBeforeNumbers extends ConsumerWidget {
  static const _label = TextStyle(
    color: AmaterasuColors.textSecondary,
    fontSize: AmaterasuTextSize.label,
  );

  const TripHomeBeforeNumbers({
    super.key,
    required this.trip,
    required this.now,
  });

  final Trip trip;
  final DateTime now;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final days = DateTime.utc(
      trip.startDate.year,
      trip.startDate.month,
      trip.startDate.day,
    ).difference(DateTime.utc(now.year, now.month, now.day)).inDays;
    final ideas = ref.watch(tripHomeBucketCountProvider(trip.id)).value;
    final data = ref.watch(tripHomeBeforeProvider(trip.id)).value;
    final ready = data == null
        ? null
        : data.readyCount(trip) * 100 ~/ tripHomeReadyTotal;
    Widget number(String key, String value, String label) => Expanded(
      child: AmaterasuCardSurface(
        key: Key('trip-home-number-$key'),
        common: true,
        today: AmaterasuCardLook.common(),
        padding: const EdgeInsets.all(AmaterasuSpacing.sm2),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                color: AmaterasuColors.accentBudget,
                fontFamily: AmaterasuFonts.title,
                fontSize: AmaterasuTextSize.display,
                fontWeight: FontWeight.w700,
              ),
            ),
            // P16: every label on one line (smaller if it does not fit).
            if (amaterasuPiccoliEnabled)
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(label, style: _label),
              )
            else
              Text(label, textAlign: TextAlign.center, style: _label),
          ],
        ),
      ),
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ottavo giro, blocco H: the title already says the phase.
          if (!amaterasuUnaVoltaEnabled) ...[
            Text.rich(
              key: const Key('trip-home-phase-pill'),
              TextSpan(
                children: [
                  TextSpan(
                    text: l10n.tripHomePreparing,
                    style: const TextStyle(
                      color: AmaterasuColors.accentAmber,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextSpan(text: ' · ${l10n.tripHomePhaseByDates}'),
                ],
              ),
              style: const TextStyle(
                color: AmaterasuColors.textSecondary,
                fontSize: AmaterasuTextSize.bodySmall,
              ),
            ),
            const SizedBox(height: AmaterasuSpacing.sm2),
          ],
          Row(
            children: [
              number(
                'days',
                '${days < 0 ? 0 : days}',
                l10n.tripHomeDaysLeftLabel(days),
              ),
              const SizedBox(width: AmaterasuSpacing.sm),
              number(
                'ideas',
                ideas == null ? '–' : '$ideas',
                amaterasuIdeeBucketEnabled
                    ? l10n.tripHomeBucketIdeasG
                    : l10n.tripHomeBucketIdeas,
              ),
              // Ottavo giro, blocco H: the readiness card below has it.
              if (!amaterasuUnaVoltaEnabled) ...[
                const SizedBox(width: AmaterasuSpacing.sm),
                number(
                  'ready',
                  ready == null ? '–' : '$ready%',
                  l10n.tripHomeReadyPercent,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
