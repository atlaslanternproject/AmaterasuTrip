// Gruppo "Dalla bucket list" in Ristoranti e Luoghi salvati (1.124.0): le
// attività della bucket list del tipo giusto non ancora trasformate, come
// riferimenti (nome e città letti dall'attività), ognuna con "Trasforma in
// ristorante" / "Trasforma in luogo". Lettura una volta per pagina.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_recent.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_bucket_transform.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:amaterasutrip/features/trips/providers/trip_can_provider.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class TripBucketGroup extends ConsumerWidget {
  const TripBucketGroup({
    super.key,
    required this.tripId,
    required this.target,
  });

  final String tripId;
  final TripBucketTarget target;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!amaterasuSectionLinksEnabled) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    final items = ref.watch(tripBucketItemsProvider(tripId)).asData?.value;
    final done = ref.watch(tripBucketTransformsProvider(tripId)).asData?.value;
    // Read only (2.1.0): the group only offers "Trasforma".
    final can = ref.watch(tripCanProvider((tripId, TripAction.addEdit)));
    if (items == null || done == null || !can) return const SizedBox.shrink();
    final shown = [
      for (final i in items)
        if (tripBucketTargetOf(i) == target && !done.containsKey(i.id)) i,
    ];
    if (shown.isEmpty) return const SizedBox.shrink();
    final uid = ref.watch(tripSearchUidProvider) ?? '';
    final restaurants = target == TripBucketTarget.restaurants;
    return Container(
      key: Key('bucket-group-${target.name}'),
      margin: const EdgeInsets.only(bottom: AmaterasuSpacing.sm2),
      padding: const EdgeInsets.all(AmaterasuSpacing.sm2),
      decoration: BoxDecoration(
        color: AmaterasuColors.surfaceWarm,
        borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
        border: Border.all(color: AmaterasuColors.borderWarm),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.favorite_rounded,
                size: 18,
                color: AmaterasuColors.accentBudget,
              ),
              const SizedBox(width: AmaterasuSpacing.sm),
              Text(
                l10n.bucketGroupTitle,
                style: const TextStyle(
                  color: AmaterasuColors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          Text(
            l10n.bucketGroupHint,
            style: const TextStyle(
              color: AmaterasuColors.textMuted,
              fontSize: AmaterasuTextSize.label,
            ),
          ),
          for (final i in shown)
            Padding(
              padding: const EdgeInsets.only(top: AmaterasuSpacing.sm),
              // Giro 14 (punto 21): the name has the whole width and the
              // button stands under it.
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    [i.name, if (i.city.trim().isNotEmpty) i.city].join(' · '),
                    key: Key('bucket-ref-${i.id}'),
                    style: const TextStyle(color: AmaterasuColors.textPrimary),
                  ),
                  const SizedBox(height: AmaterasuSpacing.xs),
                  AmaterasuButton.secondary(
                    key: Key('bucket-transform-${i.id}'),
                    icon: Icons.auto_fix_high_rounded,
                    label: restaurants
                        ? l10n.bucketTransformRestaurant
                        : l10n.bucketTransformPlace,
                    onPressed: () => transformBucketItem(
                      context,
                      ref,
                      tripId: tripId,
                      uid: uid,
                      item: i,
                      target: target,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
