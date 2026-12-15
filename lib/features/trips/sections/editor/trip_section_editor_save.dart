// Salvataggio comune degli editor delle sezioni: controlla i problemi, li
// mostra, salva, chiude se va bene e mostra un messaggio se non va.
// Spostato senza cambiamenti da trip_section_editor_frame.dart.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/l10n/app_localizations.dart';

/// Saving logic shared by the section editors: checks the problems, shows
/// them, saves, closes on success and shows a message on failure.
mixin TripSectionEditorSave<W extends StatefulWidget> on State<W> {
  List<String> messages = const [];
  bool saving = false;

  Future<void> saveWith({
    required List<String> problems,
    required Future<void> Function() save,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    if (problems.isNotEmpty) {
      setState(() => messages = problems.toSet().toList());
      return;
    }
    setState(() {
      saving = true;
      messages = const [];
    });
    try {
      await save();
      if (mounted) Navigator.pop(context, true);
    } catch (_) {
      if (mounted) setState(() => messages = [l10n.sectionsSaveError]);
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }
}
