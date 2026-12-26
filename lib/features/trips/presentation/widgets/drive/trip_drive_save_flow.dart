// Giro 19 (2.1.6): Salva con i file della scheda. Ordine: controlli (li fa
// la scheda), permesso Google subito dopo il tocco, file nel Drive con il
// nome finale, poi la voce con il link. File non caricato: Riprova / Salva
// senza file / Torna alla scheda. Voce non salvata: Riprova con lo stesso
// link, o chiudi: i file di quel tentativo vanno nel cestino solo se la voce
// di sicuro non c'è (nel dubbio restano). Mai cancellati per sempre.

import 'package:firebase_core/firebase_core.dart' show FirebaseException;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_form_dialog.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/features/trips/data/services/drive_upload_naming.dart';
import 'package:amaterasutrip/features/trips/providers/trip_drive_upload_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_drive_pending.dart';
import 'trip_drive_send.dart';

enum _Choice { retry, without, back }

/// Errors after which the item surely was not written.
const _surelyNotSaved = {
  'permission-denied',
  'invalid-argument',
  'failed-precondition',
  'not-found',
  'already-exists',
  'unauthenticated',
  'out-of-range',
  'resource-exhausted',
};

bool tripDriveSurelyNotSaved(Object error) =>
    error is FirebaseException && _surelyNotSaved.contains(error.code);

/// Uploads the files of [pending] into [path] with the final [title] and
/// [date], gives each link to [addLink], then [save]s. True when saved;
/// false when the person went back to the form or closed it.
Future<bool> tripDriveUploadThenSave(
  BuildContext context, {
  required String tripId,
  required TripDrivePending pending,
  required List<String> path,
  required DateTime date,
  required String title,
  required void Function(String link) addLink,
  required Future<void> Function() save,
  String keyPrefix = 'drive-save',
}) async {
  // No file chosen: just the item (Drive is not even looked at).
  if (pending.files.isNotEmpty) {
    final uploader = ProviderScope.containerOf(
      context,
      listen: false,
    ).read(tripDriveUploaderProvider);
    pending.attach(uploader);
    pending.setUploading(true);
    try {
      // The Google permission, right after the tap on Save.
      await uploader.prepare();
    } catch (_) {
      // The upload below fails and asks what to do.
    }
    while (pending.files.isNotEmpty) {
      if (!context.mounted) return false;
      final file = pending.files.first;
      String? link;
      try {
        link = await tripDriveSend(
          context,
          tripId: tripId,
          path: path,
          fileName: driveFileName(
            date: date,
            title: title,
            originalName: file.name,
            extension: file.extension,
          ),
          file: file,
        );
      } catch (_) {
        link = null;
      }
      if (!context.mounted) return false;
      if (link != null) {
        pending.uploaded.add(link);
        addLink(link);
        pending.removeAt(0);
        continue;
      }
      final choice = await _askUpload(context, keyPrefix);
      if (choice == _Choice.retry) continue;
      if (choice == _Choice.without) {
        pending.clearFiles();
        break;
      }
      pending.setUploading(false);
      return false;
    }
    pending.setUploading(false);
  }
  while (true) {
    try {
      await save();
      pending.uploaded.clear();
      return true;
    } catch (error) {
      if (pending.uploaded.isEmpty || !context.mounted) rethrow;
      final l10n = AppLocalizations.of(context)!;
      final again = await confirmAmaterasuAction(
        context,
        title: l10n.driveSaveFailedTitle,
        body: l10n.driveSaveFailedBody,
        confirmLabel: l10n.driveUploadRetry,
        cancelLabel: l10n.driveSaveClose,
        icon: Icons.cloud_off_rounded,
        mascot: HikariMoods.networkError,
        keyPrefix: '$keyPrefix-failed',
      );
      if (again) continue;
      // In doubt (offline, time out) the file stays: the item may exist.
      if (!tripDriveSurelyNotSaved(error)) pending.uploaded.clear();
      if (context.mounted) Navigator.pop(context, false);
      return false;
    }
  }
}

Future<_Choice> _askUpload(BuildContext context, String keyPrefix) async {
  final l10n = AppLocalizations.of(context)!;
  Widget choice(
    BuildContext c,
    _Choice value,
    String label, {
    bool main = false,
  }) {
    void pick() => Navigator.of(c).pop(value);
    final key = Key('$keyPrefix-upload-${value.name}');
    return main
        ? AmaterasuButton.primary(key: key, label: label, onPressed: pick)
        : AmaterasuButton.secondary(key: key, label: label, onPressed: pick);
  }

  final picked = await showAmaterasuFormDialog<_Choice>(
    context,
    key: Key('$keyPrefix-upload-failed'),
    mood: HikariMoods.networkError,
    barrierDismissible: false,
    title: (c) => Text(l10n.driveSaveUploadFailedTitle),
    // The three choices one under the other: they always fit.
    content: (c) => Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.driveSaveUploadFailedBody),
        const SizedBox(height: AmaterasuSpacing.md),
        choice(c, _Choice.retry, l10n.driveUploadRetry, main: true),
        const SizedBox(height: AmaterasuSpacing.sm),
        choice(c, _Choice.without, l10n.driveSaveWithoutFile),
        const SizedBox(height: AmaterasuSpacing.sm),
        choice(c, _Choice.back, l10n.driveSaveBackToForm),
      ],
    ),
    actions: (c) => const [],
  );
  return picked ?? _Choice.back;
}
