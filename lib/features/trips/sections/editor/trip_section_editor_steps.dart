// "Nuovo" a passi (passi 6l e 6x, amaterasuStepperEditorsEnabled): creare
// un elemento è una card con un blocco dell'editor per passo, barra di
// avanzamento, Indietro / Avanti / Salva; i dettagli sono l'ultimo passo,
// facoltativo. Sul computer Invio va avanti (non mentre si scrive) ed Esc
// chiude (ora tramite AmaterasuStepper in core). Modificare un elemento
// resta l'editor a tendina.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_stepper.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_section_block.dart';
import 'trip_section_step_questions.dart';

/// Involucro del componente comune [AmaterasuStepper], con gli stessi
/// argomenti di prima.
class TripSectionEditorSteps extends StatelessWidget {
  const TripSectionEditorSteps({
    super.key,
    required this.keyPrefix,
    required this.title,
    required this.steps,
    required this.messages,
    required this.saving,
    required this.onSave,
    this.stepLabels,
    this.savingLabel,
    this.missingOf,
  });

  /// Giro 20 (punto 28): what is missing on a step, when the steps are
  /// not blocks (Nuova spesa); otherwise read from each block.
  final String? Function(int step)? missingOf;

  final String keyPrefix;
  final String title;
  final List<Widget> steps;
  final List<String> messages;
  final bool saving;
  final VoidCallback onSave;

  /// Giro 14 (punto 9): il nome di ogni passo, quando il modulo lo sa
  /// (prima ogni Column diceva "Aggiungi dettagli").
  final List<String>? stepLabels;

  /// Giro 19: "Caricamento nel Drive…" on Save while files upload.
  final String? savingLabel;

  @override
  Widget build(BuildContext context) => AmaterasuStepper(
    keyPrefix: keyPrefix,
    title: title,
    steps: steps,
    messages: messages,
    saving: saving,
    onSave: onSave,
    saveLabel: savingLabel,
    // Giro 20 (punto 28): Avanti stops on the block with a field missing.
    canAdvance: amaterasuModuliChiariEnabled
        ? (step) => _missing(step) == null
        : null,
    missingOf: amaterasuModuliChiariEnabled ? _missing : null,
    // Blocco D (tavola NuovoFasi): "Passo N di M · nome del blocco".
    stepLabels: amaterasuSectionsV2Enabled
        ? (stepLabels ?? _labels(context))
        : null,
  );

  String? _missing(int step) {
    if (missingOf case final of?) return of(step);
    final s = step < steps.length ? steps[step] : null;
    return s is TripSectionBlock ? s.missing : null;
  }

  List<String> _labels(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final details = l10n.sectionsAddDetails;
    // Giro 11 (M): the steps ask a question, like the NuovoFasi board.
    String name(String title) => amaterasuTavole210Enabled
        ? tripSectionStepQuestion(l10n, title)
        : title;
    return [
      for (final s in steps)
        s is TripSectionBlock ? name(s.title) : (s is Column ? details : ''),
    ];
  }
}

/// The steps of a new item: each essential block, then the details.
List<Widget> tripSectionStepsOf(
  List<Widget> children,
  bool Function(Widget) isDetail,
) {
  final details = children.where(isDetail).toList();
  return [
    for (final c in children)
      if (!isDetail(c)) c,
    if (details.isNotEmpty) Column(children: details),
  ];
}

/// Step 6e: labels always above the fields of [child].
Widget tripSectionLabelsAbove(BuildContext context, Widget child) {
  final theme = Theme.of(context);
  return Theme(
    data: theme.copyWith(
      inputDecorationTheme: theme.inputDecorationTheme.copyWith(
        floatingLabelBehavior: FloatingLabelBehavior.always,
        alignLabelWithHint: true,
      ),
    ),
    child: child,
  );
}
