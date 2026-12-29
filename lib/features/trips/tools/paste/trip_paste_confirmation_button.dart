// Pulsante "Incolla una conferma (testo)" (blocco D, tavole Prenotazioni e
// ViaggioCreato): apre il pannello e poi gli editor già compilati.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_paste_confirmation_flow.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/trip_can_gate.dart';

class TripPasteConfirmationButton extends ConsumerWidget {
  const TripPasteConfirmationButton({super.key, required this.tripId});

  final String tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) => TripCanGate(
    tripId: tripId,
    action: TripAction.addEdit,
    child: Align(
      alignment: Alignment.centerLeft,
      child: AmaterasuButton.secondary(
        key: const Key('paste-open'),
        icon: Icons.content_paste_rounded,
        label: AppLocalizations.of(context)!.pasteButton,
        onPressed: () => tripPasteConfirmationFlow(context, ref, tripId),
      ),
    ),
  );
}
