// Stato di un'attività della bucket list verso Ristoranti e Luoghi salvati
// (1.124.0, ok dell'utente: un pulsante e un'etichetta, nessun campo, dato
// o regola della bucket list cambiati): "Già in Ristoranti" / "Già in
// Luoghi" con "Vai a ..." (evidenziato), altrimenti "Trasforma in ..."
// con la scelta della sezione.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/bucket_list/models/bucket_list_item.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_focus.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_recent.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_bucket_transform.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:amaterasutrip/features/trips/providers/trip_can_provider.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class TripBucketStatus extends ConsumerWidget {
  const TripBucketStatus({super.key, required this.item});

  final BucketListItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!amaterasuSectionLinksEnabled) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    final tripId = item.tripId;
    final done = ref.watch(tripBucketTransformsProvider(tripId)).asData?.value;
    if (done == null) return const SizedBox.shrink();
    if (done[item.id] case (final section, final id)) {
      final restaurants = section == TripSearchSection.restaurants;
      return Wrap(
        key: Key('bucket-status-${item.id}'),
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 6,
        children: [
          const Icon(
            Icons.check_circle_rounded,
            size: 16,
            color: AmaterasuColors.success,
          ),
          Text(
            restaurants ? l10n.bucketInRestaurants : l10n.bucketInPlaces,
            style: const TextStyle(color: AmaterasuColors.textSecondary),
          ),
          TextButton(
            key: Key('bucket-goto-${item.id}'),
            onPressed: () => tripSectionGoTo(
              context,
              route: section.route(tripId, id),
              id: id,
            ),
            child: Text(l10n.bucketGoTo),
          ),
        ],
      );
    }
    // Read only (2.1.0): "Già in" stays, "Trasforma in" does not.
    if (!ref.watch(tripCanProvider((tripId, TripAction.addEdit)))) {
      return const SizedBox.shrink();
    }
    final guess = tripBucketTargetOf(item);
    final uid = ref.watch(tripSearchUidProvider) ?? '';
    final order = [
      ?guess,
      for (final t in TripBucketTarget.values)
        if (t != guess) t,
    ];
    return PopupMenuButton<TripBucketTarget>(
      key: Key('bucket-transform-menu-${item.id}'),
      tooltip: l10n.bucketTransform,
      color: AmaterasuColors.surfaceCard,
      onSelected: (t) => transformBucketItem(
        context,
        ref,
        tripId: tripId,
        uid: uid,
        item: item,
        target: t,
      ),
      itemBuilder: (_) => [
        for (final t in order)
          PopupMenuItem(
            key: Key('bucket-transform-${t.name}-${item.id}'),
            value: t,
            child: Text(
              t == TripBucketTarget.restaurants
                  ? l10n.bucketTransformRestaurant
                  : l10n.bucketTransformPlace,
            ),
          ),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AmaterasuSpacing.legacy6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.auto_fix_high_rounded,
              size: 16,
              color: AmaterasuColors.accentGold,
            ),
            const SizedBox(width: AmaterasuSpacing.legacy6),
            Text(
              l10n.bucketTransform,
              style: const TextStyle(color: AmaterasuColors.accentGold),
            ),
          ],
        ),
      ),
    );
  }
}
