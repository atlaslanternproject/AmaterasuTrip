// Parte di trip_bucket_list_page.dart: revisione delle richieste
// di cancellazione in attesa.

part of 'trip_bucket_list_page.dart';

class _BucketPendingGroup {
  const _BucketPendingGroup(this.activity, this.requests);

  final BucketListItem activity;
  final List<BucketDeletionRequest> requests;
}

extension _BucketDeletionReview on _TripBucketListPageState {
  Future<List<_BucketPendingGroup>> _loadPendingDeletionGroups() async {
    if (_bucketOwnerUid != FirebaseAuth.instance.currentUser?.uid) {
      return const [];
    }

    final repository = BucketDeletionRepository(
      FirebaseFirestore.instance,
      FirebaseAuth.instance,
    );

    final results = await Future.wait(
      _items.map((activity) async {
        final requests = await repository.getPendingRequests(
          tripId: widget.tripId,
          activityId: activity.id,
        );

        final pending = requests
            .where((request) => request.isPending)
            .toList(growable: false);

        if (pending.isEmpty) return null;

        return _BucketPendingGroup(activity, pending);
      }),
    );

    return results.whereType<_BucketPendingGroup>().toList(growable: false);
  }

  Widget _pendingDeletionEntry() {
    if (_bucketOwnerUid != FirebaseAuth.instance.currentUser?.uid) {
      return const SizedBox.shrink();
    }

    return FutureBuilder<List<_BucketPendingGroup>>(
      future: _pendingDeletionFuture,
      builder: (context, snapshot) {
        final groups = snapshot.data;

        if (groups == null || groups.isEmpty) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: AmaterasuSpacing.md),
          child: Material(
            color: AmaterasuLegacySurfaces.cFF281D17,
            borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
            child: InkWell(
              borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
              onTap: () => _openDeletionReview(groups),
              child: Padding(
                padding: const EdgeInsets.all(AmaterasuSpacing.md),
                child: Row(
                  children: [
                    const Icon(
                      (amaterasuRoundedIconsEnabled
                          ? Icons.assignment_rounded
                          : Icons.assignment_outlined),
                      color: AmaterasuColors.accentGoldLight,
                    ),
                    const SizedBox(width: AmaterasuSpacing.sm2),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _l.bucketRequestsToReview,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AmaterasuColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: AmaterasuSpacing.xs),
                          Text(
                            _l.bucketProposedDeletions(groups.length),
                            style: const TextStyle(
                              color: AmaterasuColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      (amaterasuRoundedIconsEnabled
                          ? Icons.chevron_right_rounded
                          : Icons.chevron_right),
                      color: AmaterasuColors.accentGoldLight,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _openDeletionReview(List<_BucketPendingGroup> groups) async {
    await showAmaterasuChoiceSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AmaterasuColors.surfaceSheet,
      builder: (sheetContext) => FractionallySizedBox(
        heightFactor: 0.82,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(AmaterasuSpacing.legacy18),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _l.bucketDeletionRequests,
                      style: const TextStyle(
                        fontSize: AmaterasuTextSize.title,
                        fontWeight: FontWeight.bold,
                        color: AmaterasuColors.textPrimary,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: MaterialLocalizations.of(
                      context,
                    ).closeButtonTooltip,
                    onPressed: () => Navigator.pop(sheetContext),
                    icon: const Icon(
                      (amaterasuRoundedIconsEnabled
                          ? Icons.close_rounded
                          : Icons.close),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(AmaterasuSpacing.md),
                itemCount: groups.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: AmaterasuSpacing.legacy18),
                itemBuilder: (context, index) {
                  final group = groups[index];

                  return Container(
                    padding: const EdgeInsets.all(AmaterasuSpacing.md),
                    decoration: BoxDecoration(
                      color: AmaterasuLegacySurfaces.cFF30231C,
                      borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          group.activity.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AmaterasuColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: AmaterasuSpacing.xs),
                        Text(
                          group.activity.city,
                          style: const TextStyle(
                            color: AmaterasuColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: AmaterasuSpacing.sm2),
                        for (final request in group.requests)
                          Padding(
                            padding: const EdgeInsets.only(
                              bottom: AmaterasuSpacing.sm,
                            ),
                            child: Text(
                              '${request.requestedByUid}: '
                              '${request.reason.isEmpty ? _l.bucketNoReasonProvided : request.reason}',
                              style: const TextStyle(
                                color: AmaterasuColors.textPrimary,
                              ),
                            ),
                          ),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () {
                                  Navigator.pop(sheetContext);
                                  _decidePendingDeletion(group, approve: false);
                                },
                                child: Text(_l.bucketReject),
                              ),
                            ),
                            const SizedBox(width: AmaterasuSpacing.legacy10),
                            Expanded(
                              child: FilledButton(
                                onPressed: () {
                                  Navigator.pop(sheetContext);
                                  _decidePendingDeletion(group, approve: true);
                                },
                                child: Text(_l.bucketApprove),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _decidePendingDeletion(
    _BucketPendingGroup group, {
    required bool approve,
  }) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AmaterasuDialogFrame(
        mood: HikariMoods.confirmDelete,
        backgroundColor: AmaterasuColors.surfaceSheet,
        title: Text(
          approve ? _l.bucketDeletePermanently : _l.bucketRejectTheRequest,
        ),
        content: Text(
          approve
              ? _l.bucketDeleteForever(group.activity.name)
              : (amaterasuFormattatoriEnabled
                    ? _l.glossBucketRemain
                    : _l.bucketTheActivityWillRemain),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(_l.bucketCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(
              approve ? _l.bucketDeletePermanently2 : _l.bucketConfirmRejection,
            ),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    try {
      if (approve) {
        final callable = FirebaseFunctions.instanceFor(
          region: 'europe-west1',
        ).httpsCallable('approveBucketActivityDeletion');

        await callable.call(<String, dynamic>{
          'tripId': widget.tripId,
          'activityId': group.activity.id,
          'requestId': group.requests.first.id,
        });
      } else {
        final repository = BucketDeletionRepository(
          FirebaseFirestore.instance,
          FirebaseAuth.instance,
        );

        for (final request in group.requests) {
          await repository.reviewRequest(
            tripId: widget.tripId,
            activityId: group.activity.id,
            requestId: request.id,
            approve: false,
          );
        }
      }

      if (!mounted) return;

      showAmaterasuMessage(
        context,
        approve ? _l.bucketActivityDeleted : _l.bucketRequestRejected,
      );
    } catch (_) {
      if (!mounted) return;

      showAmaterasuMessage(context, _l.bucketOperationNotCompletedRefresh);
    } finally {
      if (mounted) await _refresh();
    }
  }
}
