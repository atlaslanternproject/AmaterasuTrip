// Apre l'editor di un soggiorno in un dialogo (largo al massimo 640 punti,
// margini ridotti sul telefono) e dice se il soggiorno è stato salvato.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/places/amaterasu_place_info.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/destination/services/destination_places_service.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'trip_stay_editor.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_unsaved_guard.dart';

/// Opens the editor; returns true when the stay was saved.
Future<bool> showTripStayEditor(
  BuildContext context, {
  required String tripId,
  required String authorUid,
  required Map<String, String> memberNames,
  required DestinationPlacesService places,
  required AmaterasuPlaceInfoService placeInfo,
  required Future<void> Function(TripStay stay) onSave,
  TripStay? initial,
  String defaultCurrency = 'EUR',
  (DateTime, DateTime)? suggested,
}) async {
  final narrow = MediaQuery.sizeOf(context).width < AmaterasuLayout.tabletFrom;
  final saved = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    // Giro 20 (punto 3): asks before throwing away what was written.
    builder: (_) => AmaterasuUnsavedGuard(
      outside: true,
      child: Dialog(
        backgroundColor: AmaterasuColors.surfaceCard,
        // Giro 11 (C1): the same room around it as every editor.
        insetPadding: EdgeInsets.all(
          narrow
              ? (amaterasuEditorCentraleEnabled
                    ? AmaterasuSpacing.md
                    : AmaterasuSpacing.sm)
              : AmaterasuSpacing.lg,
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AmaterasuLayout.formMaxWidth,
          ),
          child: TripStayEditor(
            tripId: tripId,
            authorUid: authorUid,
            memberNames: memberNames,
            places: places,
            placeInfo: placeInfo,
            onSave: onSave,
            initial: initial,
            defaultCurrency: defaultCurrency,
            suggested: suggested,
          ),
        ),
      ),
    ),
  );
  return saved ?? false;
}
