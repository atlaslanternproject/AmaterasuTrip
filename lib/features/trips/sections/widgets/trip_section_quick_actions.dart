// Azioni rapide di un elemento come icone (viste Elenco e Dettagli, e
// riga in fondo alla card): Info (1.85.0), Mappa, Spesa, Contatta (se c'è un contatto),
// "Aggiungi all'itinerario" (sezioni che l'Itinerario collega), Modifica e
// il cestino per chi può eliminare. Blocco C (amaterasuInfoSheetEnabled):
// al posto del cerchio (i) la freccia › che apre la scheda dell'elemento
// (nessuna dove la scheda sta già nel pannello a destra).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/core/places/widgets/amaterasu_contact_dialog.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_add_button.dart';
import 'trip_section_entry.dart';
import 'trip_section_info.dart';
import 'trip_section_quick_button.dart';

class TripSectionQuickActions extends StatelessWidget {
  const TripSectionQuickActions({
    super.key,
    required this.keyPrefix,
    required this.entry,
    this.expense,
    this.onEdit,
    this.menu,
    this.launch,
    this.itinerary,
    this.onDetail,
    this.showDetail = true,
  });

  final String keyPrefix;
  final TripSectionEntry entry;
  final Widget? expense;
  final VoidCallback? onEdit;
  final Widget? menu;
  final AmaterasuLaunch? launch;

  /// "Aggiungi all'itinerario" / "Già nell'itinerario" (1.107.0).
  final TripItineraryAddButton? itinerary;

  /// Opens the sheet of the item (blocco C); null: the common sheet.
  final VoidCallback? onDetail;

  /// False where the sheet is already in the panel on the right.
  final bool showDetail;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final maps = entry.maps;
    final id = entry.id;
    final hasContacts = amaterasuHasContacts(
      phone: entry.phone,
      email: entry.email,
      website: entry.website,
    );
    void info() => showTripSectionInfo(
      context,
      keyPrefix: keyPrefix,
      entry: entry,
      actions: [?itinerary?.asLabeled()],
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!amaterasuInfoSheetEnabled)
          TripSectionQuickButton(
            key: Key('$keyPrefix-quick-info-$id'),
            icon: Icons.info_outline_rounded,
            tooltip: l10n.sectionsInfo,
            onPressed: info,
          ),
        if (maps != null)
          TripSectionQuickButton(
            key: Key('$keyPrefix-quick-map-$id'),
            icon: (amaterasuRoundedIconsEnabled
                ? Icons.map_rounded
                : Icons.map_outlined),
            tooltip: l10n.sectionsOpenMap,
            onPressed: () => AmaterasuLinkOpener.openMaps(
              context,
              maps,
              failedMessage: l10n.commonMapsOpenFailed,
              launch: launch ?? AmaterasuLinkOpener.defaultLaunch,
            ),
          ),
        ?expense,
        ?itinerary,
        if (hasContacts)
          TripSectionQuickButton(
            key: Key('$keyPrefix-quick-contact-$id'),
            icon: (amaterasuRoundedIconsEnabled
                ? Icons.contact_phone_rounded
                : Icons.contact_phone_outlined),
            tooltip: l10n.sectionsContact,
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
        if (onEdit != null)
          TripSectionQuickButton(
            key: Key('$keyPrefix-quick-edit-$id'),
            icon: (amaterasuRoundedIconsEnabled
                ? Icons.edit_rounded
                : Icons.edit_outlined),
            tooltip: l10n.sectionsEdit,
            onPressed: onEdit,
          ),
        ?menu,
        if (amaterasuInfoSheetEnabled && showDetail)
          TripSectionQuickButton(
            key: Key('$keyPrefix-quick-detail-$id'),
            icon: Icons.chevron_right_rounded,
            tooltip: l10n.sectionsInfo,
            onPressed: onDetail ?? info,
          ),
      ],
    );
  }
}
