// Giro 20 (punto 55): i popup al centro di "Usa la cartella del Drive" e
// dei pulsanti Drive senza cartella: motivo e cosa fare (Collega la
// cartella, Incolla un link, Riprova, Ricollega, Annulla). Cartella Drive
// si apre sopra il modulo, che resta com'era.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_popup_card.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/settings/drive/trip_drive_folder_page.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// The buttons of the popups.
enum TripDriveChoice { connect, paste, cancel, retry, reconnect }

/// Popup at the centre with [body] and [choices] (the first is primary).
Future<TripDriveChoice> tripDriveProblem(
  BuildContext context, {
  required String body,
  required List<TripDriveChoice> choices,
  HikariMood mood = HikariMood.pensa,
}) async {
  final l10n = AppLocalizations.of(context)!;
  String label(TripDriveChoice c) => switch (c) {
    TripDriveChoice.connect => l10n.driveUseFolderConnect,
    TripDriveChoice.paste => l10n.driveUploadPasteLink,
    TripDriveChoice.cancel => l10n.uiCancel,
    TripDriveChoice.retry => l10n.driveUploadRetry,
    TripDriveChoice.reconnect => l10n.tripDriveFolderReconnect,
  };
  final picked = await showAmaterasuSheet<TripDriveChoice>(
    context,
    bare: true,
    builder: (sheet) => AmaterasuPopupCard(
      keyPrefix: 'drive-problem',
      mood: mood,
      title: l10n.driveUseFolderTitle,
      message: body,
      actions: [
        for (final (i, c) in choices.indexed)
          AmaterasuButton(
            key: Key('drive-problem-${c.name}'),
            kind: i == 0
                ? AmaterasuButtonKind.primary
                : AmaterasuButtonKind.secondary,
            label: label(c),
            onPressed: () => Navigator.pop(sheet, c),
          ),
      ],
    ),
  );
  return picked ?? TripDriveChoice.cancel;
}

/// No folder yet: the popup for the organiser or for the others. True
/// when the organiser linked a folder (the caller tries again).
Future<bool> tripDriveNoFolder(
  BuildContext context, {
  required String tripId,
  required bool owner,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final pick = await tripDriveProblem(
    context,
    body: owner ? l10n.driveUseFolderNoneOwner : l10n.driveUseFolderNoneOther,
    choices: [
      if (owner) TripDriveChoice.connect,
      TripDriveChoice.paste,
      TripDriveChoice.cancel,
    ],
  );
  if (pick != TripDriveChoice.connect || !context.mounted) return false;
  await tripDriveOpenFolderPage(context, tripId);
  return true;
}

/// Cartella Drive over the form, which stays as it was.
Future<void> tripDriveOpenFolderPage(BuildContext context, String tripId) =>
    ProviderScope.containerOf(
      context,
      listen: false,
    ).read(tripDriveFolderPageProvider)(context, tripId);

/// Opens Cartella Drive; a fake in the tests.
final tripDriveFolderPageProvider =
    Provider<Future<void> Function(BuildContext, String)>(
      (ref) =>
          (context, tripId) => Navigator.of(context, rootNavigator: true).push(
            MaterialPageRoute<void>(
              builder: (_) => TripDriveFolderPage(tripId: tripId),
            ),
          ),
    );
