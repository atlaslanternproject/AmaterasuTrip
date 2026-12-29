// Vista "raccoglitore" dei Luoghi salvati (blocco D, tavola LuoghiSalvati):
// riga "Tutti i 42 luoghi del viaggio", pillole per sezione con il numero
// (la pillola Luoghi salvati mostra l'elenco di sempre con tutte le sue
// azioni), luoghi per zona con le sezioni dove compaiono; il tocco apre il
// luogo dove è salvato (stesso "Vai a" di Cerca e della Mappa).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_block_stack.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_sources.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_chips.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_focus.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_places_collect.dart';

part 'trip_places_zoned_list.dart';

class TripPlacesCollector extends ConsumerWidget {
  const TripPlacesCollector({
    super.key,
    required this.tripId,
    required this.pill,
    required this.onPill,
    required this.savedList,
    this.toolbar,
    this.empty,
    this.onOwn,
  });

  /// Giro 20 (punto 20): a place saved here opens on this page.
  final ValueChanged<String>? onOwn;

  final String tripId;

  /// 'all' o il nome di una sezione (TripSearchSection.name).
  final String pill;
  final ValueChanged<String> onPill;

  /// L'elenco dei luoghi salvati di sempre (pillola Luoghi salvati).
  final Widget savedList;

  /// Giro 11 (A3): the toolbar of the page, shown above the pills; and
  /// the empty state, only when the trip has no place anywhere.
  final Widget? toolbar;
  final Widget? empty;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final data = ref.watch(tripMapDataProvider(tripId));
    final catalog = data.value?.catalog;
    if (catalog == null) {
      // Lancio 2.0.0: if the other sections cannot be read, the saved
      // places of always (their own data) instead of a sun that never stops.
      if (data.hasError) {
        return Column(
          children: [
            ?toolbar,
            Expanded(child: savedList),
          ],
        );
      }
      return const Center(child: AmaterasuLoader());
    }
    final places = tripCollectPlaces(catalog);
    if (places.isEmpty && empty != null) return empty!;
    final sections = [
      for (final s in TripSearchSection.values)
        if (places.any((p) => p.sections.contains(s))) s,
    ];
    int countOf(TripSearchSection s) =>
        places.where((p) => p.sections.contains(s)).length;
    // Giro 14 (punto 20): the same edge and width as Filtri and the cards,
    // the standard gap between the line and the pills.
    final pills = Align(
      alignment: AmaterasuLayout.listAlignment,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AmaterasuLayout.listMaxWidth,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AmaterasuSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.placesAllIntro(places.length),
                key: const Key('places-intro'),
                style: const TextStyle(color: AmaterasuColors.textSecondary),
              ),
              const SizedBox(height: AmaterasuBlockStack.gap),
              TripSectionChoices<String>(
                keyPrefix: 'places-pill',
                values: ['all', for (final s in sections) s.name],
                codeOf: (v) => v,
                labelOf: (v) => v == 'all'
                    ? '${l10n.placesAll} ${places.length}'
                    : () {
                        final s = TripSearchSection.values.byName(v);
                        // Giro 11 (A3): saved by hand = "Altri luoghi".
                        final name =
                            amaterasuDatiScorrimentoEnabled &&
                                s == TripSearchSection.savedPlaces
                            ? l10n.placesOther
                            : s.label(l10n);
                        return '$name ${countOf(s)}';
                      }(),
                selected: pill,
                onChanged: (v) => onPill(v ?? 'all'),
              ),
            ],
          ),
        ),
      ),
    );
    if (pill == TripSearchSection.savedPlaces.name) {
      return Column(
        children: [
          ?toolbar,
          pills,
          Expanded(child: savedList),
        ],
      );
    }
    final shown = pill == 'all'
        ? places
        : [
            for (final p in places)
              if (p.sections.any((s) => s.name == pill)) p,
          ];
    return Column(
      children: [
        ?toolbar,
        pills,
        Expanded(
          child: _ZonedList(tripId: tripId, places: shown, onOwn: onOwn),
        ),
      ],
    );
  }
}
