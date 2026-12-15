// Pagina Itinerario (dati veri, trips/{tripId}/itinerary): le voci scelte
// dall'utente, con i dati aggiornati degli elementi collegati (catalogo
// letto con la Mappa); viste ricordate (la prima volta secondo la fase del
// viaggio), filtri, aggiungi, modifica; elimina solo autore o proprietario.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:flutter/material.dart';
import '../models/trip_itinerary_walk.dart';
import 'trip_itinerary_tabs.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_appearance_provider.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/filters/amaterasu_filter_icon_button.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_info.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_sources.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_header.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_segments.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_recent.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../data/trip_itinerary_repository.dart';
import '../models/trip_itinerary_item.dart';
import '../models/trip_itinerary_logic.dart';
import '../models/trip_itinerary_day_memory.dart';
import 'trip_itinerary_add.dart';
import 'trip_itinerary_body.dart';
import 'trip_itinerary_day_content.dart';
import 'trip_itinerary_editor.dart';
import 'trip_itinerary_filters.dart';
import 'trip_itinerary_new_element.dart';
import 'trip_itinerary_view.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class TripItineraryScreen extends ConsumerStatefulWidget {
  const TripItineraryScreen({super.key, required this.tripId});

  final String tripId;

  @override
  ConsumerState<TripItineraryScreen> createState() => _State();
}

class _State extends ConsumerState<TripItineraryScreen> {
  final _filters = ValueNotifier(const TripItineraryFilters());

  /// Null until the user chooses (decision 6: then remembered).
  TripItineraryView? _view;
  late final String? _uid = ref.read(tripSearchUidProvider);

  @override
  void initState() {
    super.initState();
    final uid = _uid;
    if (uid != null) {
      TripItineraryViewPreferences.load(uid, widget.tripId).then((v) {
        if (v != null && mounted) setState(() => _view = v);
      });
    }
  }

  @override
  void dispose() {
    _filters.dispose();
    super.dispose();
  }

  void _setView(TripItineraryView v) {
    setState(() => _view = v);
    if (_uid != null) TripItineraryViewPreferences.save(_uid, widget.tripId, v);
  }

  Future<void> _run(Future<void> Function() action) async {
    final messenger = ScaffoldMessenger.of(context);
    final failed = AppLocalizations.of(context)!.sectionsSaveError;
    try {
      await action();
    } catch (_) {
      showAmaterasuMessageOn(messenger, failed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final repo = ref.watch(tripItineraryRepositoryProvider);
    final trip = ref.watch(tripProvider(widget.tripId)).asData?.value;
    // Only the trip days (decision 12): none while loading or undated.
    final days =
        trip == null || TripItineraryLogic.undated(trip.startDate, trip.endDate)
        ? const <DateTime>[]
        : TripItineraryLogic.days(trip.startDate, trip.endDate);
    final names = ref.watch(tripStaysMemberNamesProvider(widget.tripId));
    final catalog =
        ref.watch(tripMapDataProvider(widget.tripId)).asData?.value.catalog ??
        const [];
    final live = {for (final c in catalog) '${c.section.name}/${c.refId}': c};
    final saved =
        ref.watch(tripItineraryItemsProvider(widget.tripId)).asData?.value ??
        const <TripItineraryItem>[];
    // Linked items always show the current data of their element.
    TripItineraryItem liveOf(TripItineraryItem i) =>
        live['${i.section?.name}/${i.refId}']?.applyTo(i) ?? i;
    // "Fatto invece" with an element: its current name on the row.
    final all = [
      for (final i in saved.map(liveOf))
        i.actual == null && i.actualRefId != null
            ? i.copyWith(
                actual: () =>
                    live['${i.actualSection?.name}/${i.actualRefId}']?.title ??
                    l10n.itineraryActualLinked,
              )
            : i,
    ];
    final f = _filters.value;
    final today = TripItineraryLogic.dateOnly(DateTime.now());
    final view =
        _view ??
        (days.contains(today)
            ? TripItineraryView.day
            : TripItineraryView.timeline);
    Future<void> add() => _run(() async {
      final items = await addTripItineraryItem(
        context,
        day: f.day ?? TripItineraryDayMemory.pick(widget.tripId, days, today),
        days: days,
        tripId: widget.tripId,
        uid: _uid ?? '',
        catalog: catalog,
        linked: {for (final i in saved) '${i.section?.name}/${i.refId}'},
        createNew: (section) async {
          final id = await createTripSectionElement(
            context,
            ref,
            tripId: widget.tripId,
            uid: _uid ?? '',
            section: section,
          );
          if (id == null) return null;
          // Read again: the new element comes with its dates and parts.
          final data = await ref.refresh(
            tripMapDataProvider(widget.tripId).future,
          );
          return data.catalog
              .where((c) => c.section == section && c.refId == id)
              .firstOrNull;
        },
      );
      // New items always at the end of their day; then the user reorders.
      for (final i in TripItineraryLogic.atEnd(saved, items ?? const [])) {
        await repo.save(i);
      }
      // The day just used is the default of the next addition.
      if (items != null && items.isNotEmpty) {
        TripItineraryDayMemory.remember(widget.tripId, items.last.day);
      }
    });
    final actions = TripItineraryActions(
      units: ref.watch(amaterasuAppearanceProvider).units,
      // Quick reorder with the arrows, only without filters.
      onReorder: f.count > 0 ? null : (l) => _run(() => repo.reorder(l)),
      // Same Info window as the Map (with "Portami alla selezione").
      onInfo: (i) => showTripMapInfo(
        context,
        tripId: widget.tripId,
        point: TripMapPoint(
          id: i.id,
          title: i.title,
          place: i.place ?? TripItineraryPlace(name: i.title),
          section: i.section,
          refId: i.refId,
          day: i.day,
          time: i.time,
          status: i.status,
        ),
      ),
      canDelete: (i) => i.createdByUid == _uid || trip?.ownerUid == _uid,
      sleepOf: (d) => tripItinerarySleepAt(catalog, d),
      onEdit: (shown) => _run(() async {
        // The saved item (not the row with the name of the element).
        final i = liveOf(
          saved.where((s) => s.id == shown.id).firstOrNull ?? shown,
        );
        final changed = await editTripItineraryItem(
          context,
          item: i,
          days: days,
          catalog: catalog,
          datesFromElement:
              live['${i.section?.name}/${i.refId}']?.dated ?? false,
        );
        if (changed != null) {
          await repo.save(changed);
          TripItineraryDayMemory.remember(widget.tripId, changed.day);
        }
      }),
      // A transport part takes the other parts of the same transport along.
      onDelete: (i) => _run(() async {
        for (final x
            in i.part == null
                ? [i]
                : saved.where(
                    (x) => x.section == i.section && x.refId == i.refId,
                  )) {
          await repo.delete(x);
        }
      }),
    );
    return Scaffold(
      backgroundColor: AmaterasuColors.surfaceDeep,
      body: SafeArea(
        child: Column(
          children: [
            TripSectionHeader(
              tripId: widget.tripId,
              title: l10n.tripNavItinerary,
              subtitle: tripItinerarySubtitle(
                l10n,
                view,
                tripName: trip?.name,
                days: days.length,
              ),
              backRoute: '/trips/${widget.tripId}',
              actions: [
                IconButton(
                  key: const Key('itinerary-refresh'),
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
                AmaterasuFilterIconButton(
                  keyPrefix: 'itinerary',
                  activeCount: f.count,
                  onPressed: () => showTripItineraryFilters(
                    context,
                    filters: _filters,
                    names: names,
                    days: view == TripItineraryView.map ? days : const [],
                    onChanged: (v) => setState(() => _filters.value = v),
                  ),
                ),
                IconButton(
                  key: const Key('itinerary-add'),
                  tooltip: l10n.itineraryAdd,
                  icon: const Icon(
                    (amaterasuRoundedIconsEnabled
                        ? Icons.add_circle_rounded
                        : Icons.add_circle_outline),
                    color: AmaterasuColors.accentOrange,
                  ),
                  onPressed: days.isEmpty ? null : add,
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AmaterasuSpacing.md,
                0,
                AmaterasuSpacing.md,
                AmaterasuSpacing.sm,
              ),
              child: TripSectionSegments<TripItineraryView>(
                keyPrefix: 'itinerary',
                values: tripItineraryTabs,
                codeOf: (v) => v.name,
                labelOf: (v) => tripItineraryTabLabel(l10n, v),
                iconOf: (v) => v.icon,
                selected: view,
                onChanged: _setView,
                compact: !amaterasuItineraryV2Enabled,
              ),
            ),
            Expanded(
              child: TripItineraryBody(
                tripId: widget.tripId,
                loading: trip == null,
                view: view,
                all: all,
                shown: all.where(f.matches).toList(),
                days: days,
                actions: actions,
                filtered: f.count > 0,
                onAdd: add,
                onReorder: (items) => _run(() => repo.reorder(items)),
                onOpenDay: (d) {
                  TripItineraryDayMemory.remember(widget.tripId, d);
                  _setView(TripItineraryView.day);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
