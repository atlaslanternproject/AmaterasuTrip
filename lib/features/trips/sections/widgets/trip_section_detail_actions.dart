// Riga di azioni in fondo alla scheda di un elemento (giro 2 del 16/12):
// la stessa in tutte le sezioni. Principale piena a sinistra (Apri, se la
// sezione apre una pagina, altrimenti Modifica), poi a contorno Modifica,
// Aggiungi all'itinerario, Apri in Maps, Contatta e le azioni della
// sezione; Elimina rosso per ultimo.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/core/places/widgets/amaterasu_contact_dialog.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_info_panel.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_add_button.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_section_entry.dart';

AmaterasuInfoActions tripSectionDetailActions(
  BuildContext context, {
  required String keyPrefix,
  required TripSectionEntry entry,
  VoidCallback? onEdit,
  VoidCallback? onOpen,
  VoidCallback? onDelete,
  TripItineraryAddButton? itinerary,
  AmaterasuLaunch? launch,
  List<Widget> more = const [],
  bool fold = false,
}) {
  final l10n = AppLocalizations.of(context)!;
  final id = entry.id;
  final maps = entry.maps;
  final edit = onEdit == null
      ? null
      : (bool main) => main
            ? AmaterasuButton.primary(
                key: Key('$keyPrefix-detail-edit-$id'),
                icon: Icons.edit_rounded,
                label: l10n.sectionsDetailEdit,
                onPressed: onEdit,
              )
            : AmaterasuButton.secondary(
                key: Key('$keyPrefix-detail-edit-$id'),
                icon: Icons.edit_rounded,
                label: l10n.sectionsDetailEdit,
                onPressed: onEdit,
              );
  return AmaterasuInfoActions(
    key: Key('$keyPrefix-detail-row-$id'),
    fold: fold,
    primary: onOpen != null
        ? AmaterasuButton.primary(
            key: Key('$keyPrefix-detail-open-$id'),
            icon: Icons.open_in_full_rounded,
            label: l10n.sectionsOpen,
            onPressed: onOpen,
          )
        : edit?.call(true),
    secondary: [
      if (onOpen != null) ?edit?.call(false),
      ?itinerary?.asLabeled(),
      if (maps != null)
        AmaterasuButton.secondary(
          key: Key('$keyPrefix-detail-map-$id'),
          icon: Icons.map_rounded,
          label: l10n.sectionsOpenMapShort,
          onPressed: () => AmaterasuLinkOpener.openMaps(
            context,
            maps,
            failedMessage: l10n.commonMapsOpenFailed,
            launch: launch ?? AmaterasuLinkOpener.defaultLaunch,
          ),
        ),
      if (amaterasuHasContacts(
        phone: entry.phone,
        email: entry.email,
        website: entry.website,
      ))
        AmaterasuButton.secondary(
          key: Key('$keyPrefix-detail-contact-$id'),
          icon: Icons.contact_phone_rounded,
          label: l10n.sectionsContact,
          onPressed: () => showAmaterasuContactDialog(
            context,
            title: l10n.sectionsContactTitle(entry.title),
            phone: entry.phone,
            email: entry.email,
            website: entry.website,
            launch: launch,
            keyPrefix: '$keyPrefix-contact',
          ),
        ),
      ...more,
    ],
    delete: onDelete == null
        ? null
        : AmaterasuButton.destructive(
            key: Key('$keyPrefix-detail-delete-$id'),
            icon: Icons.delete_outline_rounded,
            label: l10n.sectionsDelete,
            onPressed: onDelete,
          ),
  );
}
