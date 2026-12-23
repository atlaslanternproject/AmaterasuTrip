// Vista "raccoglitore" dei Luoghi salvati (blocco D, tavola LuoghiSalvati):
// riga "Tutti i 42 luoghi del viaggio", pillole per sezione con il numero
// (la pillola Luoghi salvati mostra l'elenco di sempre con tutte le sue
// azioni), luoghi per zona con le sezioni dove compaiono; il tocco apre il
// luogo dove è salvato (stesso "Vai a" di Cerca e della Mappa).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_sources.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_chips.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_focus.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_places_collect.dart';

class TripPlacesCollector extends ConsumerWidget {
  const TripPlacesCollector({
    super.key,
    required this.tripId,
    required this.pill,
    required this.onPill,
    required this.savedList,
  });

  final String tripId;

  /// 'all' o il nome di una sezione (TripSearchSection.name).
  final String pill;
  final ValueChanged<String> onPill;

  /// L'elenco dei luoghi salvati di sempre (pillola Luoghi salvati).
  final Widget savedList;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final data = ref.watch(tripMapDataProvider(tripId));
    final catalog = data.asData?.value.catalog;
    if (catalog == null) {
      // Lancio 2.0.0: if the other sections cannot be read, the saved
      // places of always (their own data) instead of a sun that never stops.
      if (data.hasError) return savedList;
      return const Center(child: AmaterasuLoader());
    }
    final places = tripCollectPlaces(catalog);
    final sections = [
      for (final s in TripSearchSection.values)
        if (places.any((p) => p.sections.contains(s))) s,
    ];
    int countOf(TripSearchSection s) =>
        places.where((p) => p.sections.contains(s)).length;
    final pills = Padding(
      padding: const EdgeInsets.symmetric(horizontal: AmaterasuSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.placesAllIntro(places.length),
            key: const Key('places-intro'),
            style: const TextStyle(color: AmaterasuColors.textSecondary),
          ),
          TripSectionChoices<String>(
            keyPrefix: 'places-pill',
            values: ['all', for (final s in sections) s.name],
            codeOf: (v) => v,
            labelOf: (v) => v == 'all'
                ? '${l10n.placesAll} ${places.length}'
                : () {
                    final s = TripSearchSection.values.byName(v);
                    return '${s.label(l10n)} ${countOf(s)}';
                  }(),
            selected: pill,
            onChanged: (v) => onPill(v ?? 'all'),
          ),
        ],
      ),
    );
    if (pill == TripSearchSection.savedPlaces.name) {
      return Column(
        children: [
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
        pills,
        Expanded(
          child: _ZonedList(tripId: tripId, places: shown),
        ),
      ],
    );
  }
}

class _ZonedList extends StatelessWidget {
  const _ZonedList({required this.tripId, required this.places});

  final String tripId;
  final List<TripCollectedPlace> places;

  void _open(BuildContext context, TripCollectedPlace p) {
    final r = p.refs.first;
    final route = r.section.route(tripId, r.refId);
    if (r.section.highlights) {
      tripSectionGoTo(context, route: route, id: r.refId);
    } else {
      context.go(route);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    const small = TextStyle(
      color: AmaterasuColors.textSecondary,
      fontSize: AmaterasuTextSize.label,
    );
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AmaterasuLayout.listMaxWidth,
        ),
        child: ListView(
          key: const Key('places-collector'),
          padding: const EdgeInsets.all(AmaterasuSpacing.md),
          children: [
            for (final (zone, list) in tripPlacesByZone(places)) ...[
              Padding(
                padding: const EdgeInsets.only(top: AmaterasuSpacing.sm2),
                child: Text(
                  zone ?? l10n.placesOther,
                  style: const TextStyle(
                    color: AmaterasuColors.accentAmber,
                    fontSize: AmaterasuTextSize.section,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              for (final p in list)
                ListTile(
                  key: Key('places-row-${p.refs.first.refId}'),
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    p.refs.first.section.icon,
                    color: AmaterasuColors.accentBudget,
                  ),
                  title: Text(
                    p.name,
                    style: const TextStyle(color: AmaterasuColors.textPrimary),
                  ),
                  subtitle: Text(
                    p.sections.map((s) => s.label(l10n)).join(' · '),
                    style: small,
                  ),
                  onTap: () => _open(context, p),
                ),
            ],
            const SizedBox(height: AmaterasuSpacing.md),
            Text(l10n.placesOnce, style: small),
          ],
        ),
      ),
    );
  }
}
