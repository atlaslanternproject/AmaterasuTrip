// Parte di trip_bucket_list_page.dart (giro 14, punto 22): "Nuova idea" a
// passi con il componente comune AmaterasuStepper, come gli altri "Nuovo":
// dove si trova, che cos'è, poi i dettagli facoltativi.

part of 'trip_bucket_list_page.dart';

extension _BucketNewIdeaSteps on _TripBucketListPageState {
  Widget _bucketNewIdeaSteps(
    BuildContext dialogContext, {
    required List<List<Widget>> steps,
    required bool saving,
    required Future<void> Function() onSave,
  }) {
    // Giro 16 (punto 6): the one frame of every "Nuovo".
    return AmaterasuNewDialog(
      child: AmaterasuStepper(
        keyPrefix: 'bucket-new',
        title: _l.bucketNewActivity,
        steps: [
          for (final group in steps)
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: group,
            ),
        ],
        stepLabels: [
          _l.bucketStepWhere,
          _l.bucketStepWhat,
          _l.sectionsAddDetails,
        ],
        messages: const [],
        saving: saving,
        onSave: onSave,
        onCancel: () => Navigator.pop(dialogContext),
      ),
    );
  }
}
