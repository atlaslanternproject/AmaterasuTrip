// Parte di trip_bucket_list_page.dart (settimo giro, blocco A, punto M50):
// nel pannello a destra sul computer, la riga dei voti sotto la scheda.
// Priorità del gruppo con il voto comune, quanti hanno votato e "Il mio
// voto" con gli stessi quattro pulsanti della card.

// ignore_for_file: invalid_use_of_protected_member
part of 'trip_bucket_list_page.dart';

extension _BucketV2Panel on _TripBucketListPageState {
  /// Null with the switch off: the panel stays as before.
  Widget? _bucketPanelVotes(BucketListItem item) {
    if (!amaterasuModuliAllineatiEnabled) return null;
    const label = TextStyle(
      color: AmaterasuColors.textSecondary,
      fontSize: AmaterasuTextSize.label,
    );
    final level = _bucketGroupLevel(item);
    return Column(
      key: Key('bucket-panel-votes-${item.id}'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(_l.bucketGroupPriorityV2, style: label),
            const SizedBox(width: AmaterasuSpacing.sm),
            AmaterasuVoto(level: level ?? '-'),
            const SizedBox(width: AmaterasuSpacing.sm),
            Expanded(
              child: Text(
                _l.bucketVotedOf(_bucketVoted(item), _members.length),
                style: label,
              ),
            ),
          ],
        ),
        const SizedBox(height: AmaterasuSpacing.sm2),
        Text(_l.bucketMyVoteV2, style: label),
        const SizedBox(height: AmaterasuSpacing.xs),
        BucketVoteButtons(
          id: 'panel-${item.id}',
          myVote: _bucketMine(item),
          onVote: (p) => _vote(item, p),
        ),
      ],
    );
  }
}
