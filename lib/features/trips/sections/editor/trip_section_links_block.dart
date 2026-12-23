// Blocco "Link utili" degli editor delle sezioni: il campo comune
// AmaterasuLinksField dentro la sezione a tendina delle sezioni, chiusa
// quando non ci sono link. Con [upload] (blocco H, 2.1.0) sotto i link c'è
// "Aggiungi un file", che carica nel Drive del viaggio e aggiunge il link.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/links/amaterasu_links_field.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/drive/trip_drive_upload_button.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_section_block.dart';

/// Where "Aggiungi un file" uploads, read at the tap.
class TripSectionLinksUpload {
  const TripSectionLinksUpload({
    required this.tripId,
    required this.path,
    required this.date,
    required this.title,
  });

  final String tripId;
  final List<String> Function() path;
  final DateTime Function() date;
  final String Function() title;
}

class TripSectionLinksBlock extends StatelessWidget {
  const TripSectionLinksBlock({
    super.key,
    required this.keyPrefix,
    required this.draft,
    required this.onChanged,
    this.upload,
  });

  final String keyPrefix;
  final AmaterasuLinksDraft draft;
  final VoidCallback onChanged;
  final TripSectionLinksUpload? upload;

  @override
  Widget build(BuildContext context) => TripSectionBlock(
    title: AppLocalizations.of(context)!.commonUsefulLinks,
    icon: Icons.link_rounded,
    initiallyOpen: draft.links.isNotEmpty,
    children: [
      AmaterasuLinksField(
        keyPrefix: keyPrefix,
        draft: draft,
        onChanged: onChanged,
      ),
      if (upload case final u? when amaterasuDriveCaricaEnabled)
        TripDriveUploadButton(
          tripId: u.tripId,
          keyPrefix: keyPrefix,
          path: u.path,
          date: u.date,
          title: u.title,
          onUploaded: (link) {
            if (draft.put(link)) onChanged();
          },
        ),
    ],
  );
}
