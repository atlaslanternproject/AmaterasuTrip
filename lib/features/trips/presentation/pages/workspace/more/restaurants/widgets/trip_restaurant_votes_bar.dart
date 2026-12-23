// Voti di un ristorante nella card, con la stessa idea della bucket list:
// il proprio voto (SS, S, A, B; toccandolo di nuovo lo si toglie) e quanti
// viaggiatori hanno scelto ogni livello.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_voto.dart';
import 'package:amaterasutrip/features/trips/bucket_list/models/bucket_priority.dart';
import 'package:amaterasutrip/features/trips/bucket_list/presentation/widgets/bucket_card_v2.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/restaurants/models/trip_restaurant.dart';
import 'package:amaterasutrip/features/trips/restaurants/models/trip_restaurant_votes.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class TripRestaurantVotesBar extends StatelessWidget {
  const TripRestaurantVotesBar({
    super.key,
    required this.item,
    required this.uid,
    required this.onVote,
  });

  final TripRestaurant item;
  final String? uid;
  final void Function(String? level) onVote;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final mine = item.votes[uid];
    final counts = TripRestaurantVotes.counts(item.votes);
    if (amaterasuVotoRistorantiEnabled) return _common(l10n, mine);
    return Padding(
      padding: const EdgeInsets.only(top: AmaterasuSpacing.sm2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.restaurantVotesTitle(item.votes.length),
            style: const TextStyle(
              color: AmaterasuColors.textSecondary,
              fontSize: AmaterasuTextSize.bodySmall,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.legacy6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final level in TripRestaurantVotes.levels)
                ChoiceChip(
                  key: Key('restaurant-vote-${item.id}-$level'),
                  label: Text('$level · ${counts[level]}'),
                  selected: mine == level,
                  selectedColor: AmaterasuColors.accentBudget.withValues(
                    alpha: 0.3,
                  ),
                  onSelected: uid == null
                      ? null
                      : (on) => onVote(on ? level : null),
                ),
            ],
          ),
        ],
      ),
    );
  }

  /// Nono giro, blocco G: the four common buttons of the Bucket list (a
  /// second tap on the chosen one removes the vote) and the group level.
  Widget _common(AppLocalizations l10n, String? mine) {
    const label = TextStyle(
      color: AmaterasuColors.textSecondary,
      fontSize: AmaterasuTextSize.label,
    );
    final points = [
      for (final v in item.votes.values)
        if (TripRestaurantVotes.levels.contains(v))
          BucketPriority.fromCode(v).points,
    ];
    final group = points.isEmpty
        ? null
        : amaterasuVotoFromAverage(
            points.reduce((a, b) => a + b) / points.length,
          );
    return Padding(
      key: Key('restaurant-votes-${item.id}'),
      padding: const EdgeInsets.only(top: AmaterasuSpacing.sm2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(l10n.bucketGroupPriorityV2, style: label),
              const SizedBox(width: AmaterasuSpacing.sm),
              AmaterasuVoto(level: group ?? '-'),
              const SizedBox(width: AmaterasuSpacing.sm),
              Expanded(
                child: Text(
                  l10n.restaurantVotesTitle(item.votes.length),
                  style: label,
                ),
              ),
            ],
          ),
          const SizedBox(height: AmaterasuSpacing.sm2),
          Text(l10n.bucketMyVoteV2, style: label),
          const SizedBox(height: AmaterasuSpacing.xs),
          BucketVoteButtons(
            id: 'restaurant-${item.id}',
            myVote: mine == null ? null : BucketPriority.fromCode(mine),
            onVote: (p) {
              if (uid == null) return;
              final code = p.name.toUpperCase();
              onVote(code == mine ? null : code);
            },
          ),
        ],
      ),
    );
  }
}
