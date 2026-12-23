// Parte di trip_bucket_list_page.dart: richiesta di cancellazione
// di un'attività.

part of 'trip_bucket_list_page.dart';

extension _BucketActivityDeletionRequest on _TripBucketListPageState {
  Future<bool> _confirmDeletionRequest(
    BuildContext dialogContext,
    BucketListItem activity,
  ) async {
    final first = await showDialog<bool>(
      context: dialogContext,
      builder: (context) => AmaterasuDialogFrame(
        mood: HikariMoods.choice,
        backgroundColor: AmaterasuColors.surfaceSheet,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AmaterasuRadius.lg2),
        ),
        title: Text(_l.bucketRequestDeletion),
        content: Text(_l.bucketDeleteRequestBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(_l.bucketCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(_l.bucketContinue),
          ),
        ],
      ),
    );
    if (first != true || !dialogContext.mounted) return false;

    final confirmation = TextEditingController();
    bool second = false;
    try {
      second =
          await showDialog<bool>(
            context: dialogContext,
            builder: (context) => StatefulBuilder(
              builder: (context, refresh) => AmaterasuDialogFrame(
                mood: HikariMoods.confirmDelete,
                backgroundColor: AmaterasuColors.surfaceSheet,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AmaterasuRadius.lg2),
                ),
                title: Text(_l.bucketConfirmTheRequest),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_l.bucketTypeDeleteToConfirm),
                    const SizedBox(height: AmaterasuSpacing.md),
                    TextField(
                      controller: confirmation,
                      autofocus: true,
                      onChanged: (_) => refresh(() {}),
                      decoration: InputDecoration(
                        hintText: _l.bucketDelete,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: Text(_l.bucketCancel),
                  ),
                  FilledButton(
                    onPressed: confirmation.text.trim() == _l.bucketDelete
                        ? () => Navigator.pop(context, true)
                        : null,
                    child: Text(_l.bucketSendRequest),
                  ),
                ],
              ),
            ),
          ) ??
          false;
    } finally {
      confirmation.dispose();
    }
    if (!second || !dialogContext.mounted) return false;
    try {
      final repository = BucketDeletionRepository(
        FirebaseFirestore.instance,
        FirebaseAuth.instance,
      );
      await repository.requestDeletion(
        tripId: widget.tripId,
        activityId: activity.id,
      );
      if (dialogContext.mounted) {
        showAmaterasuMessage(dialogContext, _l.bucketRequestSentTheActivity);
      }
      return true;
    } catch (_) {
      if (dialogContext.mounted) {
        showAmaterasuMessage(dialogContext, _l.bucketRequestFailedOrAlready);
      }
      return false;
    }
  }
}
