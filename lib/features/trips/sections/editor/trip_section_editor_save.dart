// Salvataggio comune degli editor delle sezioni: controlla i problemi, li
// mostra, salva, chiude se va bene e mostra un messaggio se non va.
// Giro 19 (2.1.6): con [drive] prima i file vanno nel Drive (Salva dice
// "Caricamento nel Drive…"), poi la voce; dopo una modifica i file seguono
// il nuovo titolo e la nuova data.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/drive/trip_drive_save_flow.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_section_drive_files.dart';

/// Saving logic shared by the section editors: checks the problems, shows
/// them, saves, closes on success and shows a message on failure.
mixin TripSectionEditorSave<W extends StatefulWidget> on State<W> {
  List<String> messages = const [];
  bool saving = false;

  /// Giro 19: the text of Save while the files go to Drive.
  String? savingLabel;

  /// Giro 20 (punto 29): only the problems still there stay red, as soon
  /// as a field is right again.
  void keepOnly(List<String> now) {
    if (!amaterasuModuliChiariEnabled || messages.isEmpty) return;
    final kept = [
      for (final m in messages)
        if (now.contains(m)) m,
    ];
    if (kept.length != messages.length) setState(() => messages = kept);
  }

  Future<void> saveWith({
    required List<String> problems,
    required Future<void> Function() save,
    TripSectionDriveFiles? drive,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    if (problems.isNotEmpty) {
      setState(() => messages = problems.toSet().toList());
      return;
    }
    final files = amaterasuDriveAlSalvataggioEnabled ? drive : null;
    setState(() {
      saving = true;
      messages = const [];
      if (files != null && files.pending.files.isNotEmpty) {
        savingLabel = l10n.driveSavingUpload;
      }
    });
    try {
      if (files == null) {
        await save();
      } else {
        final u = files.upload;
        final saved = await tripDriveUploadThenSave(
          context,
          tripId: u.tripId,
          pending: files.pending,
          path: u.path(),
          date: u.date(),
          title: u.title(),
          addLink: (link) {
            if (files.links.put(link) && mounted) setState(() {});
          },
          save: save,
        );
        if (!saved || !mounted) return;
        await files.renameAfterSave(context);
      }
      if (mounted) Navigator.pop(context, true);
    } catch (_) {
      if (mounted) setState(() => messages = [l10n.sectionsSaveError]);
    } finally {
      if (mounted) {
        setState(() {
          saving = false;
          savingLabel = null;
        });
      }
    }
  }
}
