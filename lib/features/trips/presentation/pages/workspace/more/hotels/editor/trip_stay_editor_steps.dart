// Nuovo alloggio a passi (ottavo giro, blocco D): Luogo > Date > Tipo e
// stato > Dettagli con il componente comune dei "Nuovo" (AmaterasuStepper),
// Hikari sul primo passo e i campi senza i contatori "0/200". Modificare un
// alloggio resta l'editor di sempre.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_stepper.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_hikari_note.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// No "0/200" under the fields of the new stay (the limit stays).
extension TripStayNoCounter on InputDecoration {
  InputDecoration get noCounterV2 =>
      amaterasuNuovoAlloggioEnabled ? copyWith(counterText: '') : this;
}

class TripStayEditorStepsV2 extends StatelessWidget {
  const TripStayEditorStepsV2({
    super.key,
    required this.place,
    required this.dates,
    required this.typeAndStatus,
    required this.details,
    required this.messages,
    required this.saving,
    required this.onSave,
    required this.hasPlace,
  });

  final Widget place;
  final Widget dates;
  final List<Widget> typeAndStatus;
  final List<Widget> details;
  final List<String> messages;
  final bool saving;
  final VoidCallback onSave;

  /// The first step needs a name or a place.
  final bool Function() hasPlace;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    const gap = SizedBox(height: AmaterasuSpacing.md);
    return AmaterasuStepper(
      keyPrefix: 'stay-steps',
      title: l10n.staysEditorNewTitle,
      messages: messages,
      saving: saving,
      onSave: onSave,
      stepLabels: [
        l10n.staysSectionPlace,
        l10n.staysStepDatesV2,
        l10n.staysStepTypeV2,
        l10n.sectionsAddDetails,
      ],
      canAdvance: (step) => step != 0 || hasPlace(),
      missingOf: (step) => step == 0 ? l10n.staysMissingPlaceV2 : null,
      steps: [
        Column(
          children: [
            AmaterasuHikariNote(
              text: l10n.staysStepsHikariV2,
              mood: HikariMoods.form,
            ),
            gap,
            place,
          ],
        ),
        dates,
        Column(
          children: [
            for (final w in typeAndStatus) ...[w, gap],
          ],
        ),
        Column(
          children: [
            for (final w in details) ...[w, gap],
          ],
        ),
      ],
    );
  }
}
