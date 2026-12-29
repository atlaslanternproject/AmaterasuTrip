// Pagina Mappa (solo lettura): tutti gli elementi con posizione, letti
// all'apertura ("Aggiorna" rilegge), filtri condivisi e ricerca locale;
// "Vicino a me" con amaterasuPhasesV2Enabled (trip_map_near_sheet.dart).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:amaterasutrip/core/widgets/filters/amaterasu_filter_icon_button.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_logic.dart';
import 'package:amaterasutrip/features/trips/itinerary/data/trip_itinerary_repository.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_filters.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_header.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'trip_map_search_row.dart';
import 'trip_map_point.dart';
import 'trip_map_sources.dart';
import 'trip_map_near_sheet.dart';
import 'trip_map_view.dart';
import 'package:amaterasutrip/core/widgets/feedback/amaterasu_error_box.dart';

class TripMapScreen extends ConsumerStatefulWidget {
  const TripMapScreen({super.key, required this.tripId});

  final String tripId;

  @override
  ConsumerState<TripMapScreen> createState() => _TripMapScreenState();
}

class _TripMapScreenState extends ConsumerState<TripMapScreen> {
  final _filters = ValueNotifier(const TripItineraryFilters());

  /// Blocco E: ricerca locale tra i posti già letti (nessuna chiamata).
  String _query = '';

  @override
  void dispose() {
    _filters.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final data = ref.watch(tripMapDataProvider(widget.tripId));
    final trip = ref.watch(tripProvider(widget.tripId)).asData?.value;
    final days = trip == null
        ? const <DateTime>[]
        : TripItineraryLogic.days(trip.startDate, trip.endDate);
    final names = ref.watch(tripStaysMemberNamesProvider(widget.tripId));
    final f = _filters.value;
    void openFilters() => showTripItineraryFilters(
      context,
      filters: _filters,
      names: names,
      days: days,
      inItineraryFilter: true,
      onChanged: (v) => setState(() => _filters.value = v),
    );
    return Scaffold(
      backgroundColor: AmaterasuColors.page,
      body: SafeArea(
        child: Column(
          children: [
            TripSectionHeader(
              tripId: widget.tripId,
              title: l10n.tripMapTitle,
              // Giro 20 (D19): the map is a voice of the bar, no arrow.
              showBack: !amaterasuPuntiMinoriEnabled,
              subtitle: amaterasuItineraryV2Enabled
                  ? Text(
                      l10n.mapSubtitle,
                      style: const TextStyle(
                        color: AmaterasuColors.textSecondary,
                      ),
                    )
                  : null,
              actions: [
                if (amaterasuPhasesV2Enabled)
                  IconButton(
                    key: const Key('map-near-me'),
                    tooltip: l10n.mapNearMe,
                    icon: const Icon(
                      Icons.near_me_rounded,
                      color: AmaterasuColors.textPrimary,
                    ),
                    onPressed: () => showTripMapNear(
                      context,
                      data.value?.points ?? const [],
                    ),
                  ),
                // Giro 20 (D19): the map follows the sections by itself.
                if (!amaterasuPuntiMinoriEnabled)
                  IconButton(
                    key: const Key('map-refresh'),
                    tooltip: l10n.searchRefresh,
                    icon: const Icon(
                      (amaterasuRoundedIconsEnabled
                          ? Icons.refresh_rounded
                          : Icons.refresh),
                      color: AmaterasuColors.textPrimary,
                    ),
                    onPressed: () =>
                        ref.invalidate(tripMapDataProvider(widget.tripId)),
                  ),
                if (!amaterasuPiuFiltriEnabled)
                  AmaterasuFilterIconButton(
                    keyPrefix: 'itinerary',
                    activeCount: f.count,
                    onPressed: openFilters,
                  ),
              ],
            ),
            if (amaterasuItineraryV2Enabled)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AmaterasuSpacing.md,
                  vertical: AmaterasuSpacing.xs,
                ),
                child: TripMapSearchRow(
                  activeFilters: f.count,
                  onFilters: openFilters,
                  onClear: () => setState(
                    () => _filters.value = const TripItineraryFilters(),
                  ),
                  onQuery: (v) => setState(() => _query = v),
                ),
              ),
            Expanded(
              child: data.when(
                loading: () => const Center(child: AmaterasuLoader()),
                error: (_, _) => Center(
                  // Quinto giro, blocco H: the common error box.
                  child: amaterasuKitPaginaEnabled
                      ? AmaterasuErrorBox(
                          key: const Key('map-retry'),
                          message: l10n.mapError,
                          onRetry: () => ref.invalidate(
                            tripMapDataProvider(widget.tripId),
                          ),
                        )
                      : TextButton(
                          key: const Key('map-retry'),
                          onPressed: () => ref.invalidate(
                            tripMapDataProvider(widget.tripId),
                          ),
                          child: Text('${l10n.mapError} ${l10n.mapRetry}'),
                        ),
                ),
                data: (d) {
                  // Read only while the filter is on (no listener otherwise).
                  final linked = f.inItinerary != true
                      ? const <String>{}
                      : {
                          for (final i
                              in ref
                                      .watch(
                                        tripItineraryItemsProvider(
                                          widget.tripId,
                                        ),
                                      )
                                      .asData
                                      ?.value ??
                                  const <TripItineraryItem>[])
                            '${i.section?.name}/${i.refId}',
                        };
                  final shown = [
                    for (final p in d.points)
                      if (f.matchesPoint(p) && tripMapPointMatches(p, _query))
                        p,
                  ];
                  return TripMapView(
                    tripId: widget.tripId,
                    points: shown,
                    routes: tripMapRoutes(shown),
                    dimmed: {
                      if (f.day != null)
                        for (final p in shown)
                          if (p.day == null) p.id,
                      // "In itinerario": the elements already inserted.
                      for (final p in shown)
                        if (linked.contains('${p.section?.name}/${p.refId}'))
                          p.id,
                    },
                    withoutPosition: d.withoutPosition,
                    infoPanel: true,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
