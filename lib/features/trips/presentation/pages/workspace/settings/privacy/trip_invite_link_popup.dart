// "Link di invito" in Impostazioni viaggio > Privacy (giro 11, E3): un
// popup al centro. Dal giro 15 (2.1.4) dentro c'è il componente unico
// dell'invito (TripInviteActions): Copia, Condividi, Rigenera e Revoca.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_form_dialog.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/invite/trip_invite_actions.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

Future<void> showTripInviteLinkPopup(
  BuildContext context, {
  required String tripId,
  required String tripName,
}) => showAmaterasuFormDialog<void>(
  context,
  key: const Key('invite-popup'),
  mood: HikariMoods.choice,
  title: (dialogContext) =>
      Text(AppLocalizations.of(dialogContext)!.tripPrivacyInviteLink),
  // A fixed width: the old AlertDialog (popups switch off) measures its
  // content, and the grid of buttons cannot be measured.
  content: (dialogContext) => SizedBox(
    width: AmaterasuLayout.popupMaxWidth,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          AppLocalizations.of(dialogContext)!.readableLinksInviteHint,
          style: const TextStyle(color: AmaterasuColors.textSecondary),
        ),
        const SizedBox(height: AmaterasuSpacing.md),
        TripInviteActions(tripId: tripId, tripName: tripName),
      ],
    ),
  ),
  actions: (dialogContext) => [
    TextButton(
      key: const Key('invite-popup-close'),
      onPressed: () => Navigator.of(dialogContext).pop(),
      child: Text(MaterialLocalizations.of(dialogContext).closeButtonLabel),
    ),
  ],
);
