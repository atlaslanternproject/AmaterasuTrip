// Card di un'attività della bucket list come la tavola Bucket (settimo giro,
// blocco A): foto, stato dei voti, nome in serif, una riga con città e
// categoria, "Il mio voto", la priorità del gruppo con il voto comune e
// le azioni in fondo. Niente media in decimi: una sola scala SS/S/A/B.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_status_pill.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_voto.dart';
import 'package:amaterasutrip/features/trips/bucket_list/models/bucket_priority.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// The look of the bucket cards when the common card is off.
const bucketCardLook = AmaterasuCardLook(
  color: AmaterasuColors.surfaceSheet,
  radius: AmaterasuRadius.lg2,
  border: AmaterasuColors.borderAccent,
  borderWidth: 1.6,
);

class BucketCardV2 extends StatelessWidget {
  const BucketCardV2({
    super.key,
    required this.id,
    required this.name,
    required this.line,
    required this.photo,
    required this.myVote,
    required this.groupLevel,
    required this.voted,
    required this.members,
    required this.onVote,
    this.showVotes = true,
    required this.actions,
  });

  final String id;
  final String name;

  /// "Kyoto · Tempio · 120 min".
  final String line;
  final Widget photo;
  final BucketPriority? myVote;

  /// SS/S/A/B of the group; null = nobody voted.
  final String? groupLevel;
  final int voted;
  final int members;
  final ValueChanged<BucketPriority> onVote;

  /// False when the panel on the right has the vote buttons.
  final bool showVotes;

  /// The common row of actions (itinerary, edit, details).
  final Widget actions;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final allVoted = members > 0 && voted == members;
    const label = TextStyle(
      color: AmaterasuColors.textSecondary,
      fontSize: AmaterasuTextSize.label,
    );
    return AmaterasuCardSurface(
      key: Key('bucket-card-$id'),
      padding: const EdgeInsets.all(AmaterasuSpacing.sm2),
      photo: true,
      today: bucketCardLook,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
            child: photo,
          ),
          const SizedBox(height: AmaterasuSpacing.sm2),
          AmaterasuStatusPill.tone(
            key: Key('bucket-vote-status-$id'),
            icon: allVoted
                ? Icons.check_circle_rounded
                : Icons.schedule_rounded,
            tone: allVoted
                ? AmaterasuStatusTone.success
                : AmaterasuStatusTone.warning,
            label: allVoted
                ? l10n.bucketAllVoted
                : l10n.bucketMissingVotes(members - voted),
          ),
          const SizedBox(height: AmaterasuSpacing.sm),
          Text(
            name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AmaterasuColors.textCream,
              fontSize: AmaterasuTextSize.title,
              fontFamily: AmaterasuFonts.title,
              fontWeight: FontWeight.w700,
              height: 1.15,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.xs),
          Text(
            line,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: label,
          ),
          const SizedBox(height: AmaterasuSpacing.sm2),
          if (showVotes) ...[
            Text(l10n.bucketMyVoteV2, style: label),
            const SizedBox(height: AmaterasuSpacing.xs),
            BucketVoteButtons(id: id, myVote: myVote, onVote: onVote),
          ],
          const SizedBox(height: AmaterasuSpacing.sm2),
          Row(
            children: [
              Text(l10n.bucketGroupPriorityV2, style: label),
              const SizedBox(width: AmaterasuSpacing.sm),
              AmaterasuVoto(level: groupLevel ?? '-'),
              const SizedBox(width: AmaterasuSpacing.sm),
              // Ottavo giro, blocco H: the pill above already says it.
              Expanded(
                child: Text(
                  amaterasuUnaVoltaEnabled
                      ? ''
                      : l10n.bucketVotedOf(voted, members),
                  key: Key('bucket-voted-$id'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: label,
                ),
              ),
            ],
          ),
          Align(alignment: Alignment.centerRight, child: actions),
        ],
      ),
    );
  }
}

/// The four SS/S/A/B buttons of "Il mio voto": chosen full, others outlined.
class BucketVoteButtons extends StatelessWidget {
  const BucketVoteButtons({
    super.key,
    required this.id,
    required this.myVote,
    required this.onVote,
  });

  final String id;
  final BucketPriority? myVote;
  final ValueChanged<BucketPriority> onVote;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      for (final priority in BucketPriority.values)
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(right: AmaterasuSpacing.xs),
            child: Material(
              color: priority == myVote
                  ? AmaterasuColors.accentBudget
                  : Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AmaterasuRadius.md),
                side: priority == myVote
                    ? BorderSide.none
                    : const BorderSide(color: AmaterasuColors.borderAccent),
              ),
              child: InkWell(
                key: Key('bucket-vote-$id-${priority.name}'),
                borderRadius: BorderRadius.circular(AmaterasuRadius.md),
                onTap: () => onVote(priority),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: AmaterasuSpacing.sm,
                  ),
                  child: Text(
                    priority.name.toUpperCase(),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: priority == myVote
                          ? AmaterasuColors.onAccent
                          : AmaterasuColors.textSecondary,
                      fontWeight: FontWeight.w700,
                      fontSize: AmaterasuTextSize.bodySmall,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
    ],
  );
}
