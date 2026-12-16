// Parte di trip_bucket_list_page.dart: riga sotto il titolo come la tavola
// Bucket (blocco D, amaterasuSectionsV2Enabled): "37 idee · 4 viaggiatori ·
// 3 da votare". Usa il conteggio già letto e i voti delle idee caricate.

part of 'trip_bucket_list_page.dart';

extension _BucketSummaryLine on _TripBucketListPageState {
  /// Il titolo di sempre (spostato qui senza cambiamenti).
  Widget _bucketTitle(Color cream) => Text(
    amaterasuFormattatoriEnabled ? _l.glossBucketList : 'Bucket List',
    style: TextStyle(
      color: cream,
      fontSize: AmaterasuTextSize.display,
      fontWeight: FontWeight.w700,
    ),
  );

  Widget _summaryLine() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    final toVote = _items
        .where((i) => (_itemVotes[i.id] ?? const {})[uid] == null)
        .length;
    return FutureBuilder<int>(
      future: _totalCountFuture,
      builder: (context, snap) => Text(
        AppLocalizations.of(context)!.sectionsSummaryBucket(
          snap.data ?? _items.length,
          _members.length,
          toVote,
        ),
        key: const Key('bucket-summary'),
        style: const TextStyle(color: AmaterasuColors.textSecondary),
      ),
    );
  }
}
