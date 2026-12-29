// Pagina Itinerario (dati veri, trips/{tripId}/itinerary): le voci scelte
// dall'utente, con i dati aggiornati degli elementi collegati (catalogo
// letto con la Mappa); viste ricordate (la prima volta secondo la fase del
// viaggio), filtri, aggiungi, modifica; elimina solo autore o proprietario.

import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:amaterasutrip/features/trips/providers/trip_can_provider.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/format/amaterasu_display_name.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_add_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:flutter/material.dart';
import '../models/trip_itinerary_walk.dart';
import 'trip_itinerary_tabs.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'trip_itinerary_fab.dart';
import 'package:amaterasutrip/core/appearance/amaterasu_appearance_provider.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/filters/amaterasu_filter_bar.dart';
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
import '../models/trip_itinerary_ref.dart';
import '../models/trip_itinerary_logic.dart';
import '../models/trip_itinerary_day_memory.dart';
import 'trip_itinerary_add.dart';
import 'trip_itinerary_body.dart';
import 'trip_itinerary_day_content.dart';
import 'trip_itinerary_editor.dart';
import 'trip_itinerary_filters.dart';
import 'trip_itinerary_new_element.dart';
import 'trip_itinerary_view.dart';
import 'trip_itinerary_delete_confirm.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_fit_row.dart';
part 'trip_itinerary_screen_actions.dart';
part 'trip_itinerary_screen_tabs.dart';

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

  void _setFilters(TripItineraryFilters v) =>
      setState(() => _filters.value = v);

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
        ref.watch(tripMapDataProvider(widget.tripId)).value?.catalog ??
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
    // Giro 20 (S55): no Mappa view where the map has its own column.
    final view = tripItineraryViewFor(
      MediaQuery.sizeOf(context).width,
      _view ??
          (days.contains(today)
              ? TripItineraryView.day
              : TripItineraryView.timeline),
    );
    Future<void> add() => _add(
      repo: repo,
      days: days,
      day: f.day ?? TripItineraryDayMemory.pick(widget.tripId, days, today),
      catalog: catalog,
      saved: saved,
    );
    final actions = _actions(
      repo: repo,
      filtered: f.count > 0,
      days: days,
      catalog: catalog,
      saved: saved,
      live: live,
      ownerUid: trip?.ownerUid,
    );
    return Scaffold(
      backgroundColor: AmaterasuColors.page,
      // Giro 20 (punto 52): no "+" for Solo lettura.
      floatingActionButton: _canAdd
          ? tripItineraryFab(context, days, add)
          : null,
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
              // Sesto giro, blocco F: pagina della barra, niente freccia.
              showBack: !amaterasuAncoraDaFareEnabled,
              actions: _headerActions(l10n, days: days, view: view, onAdd: add),
            ),
            ..._tabsAndFilters(l10n, view, f, names, days),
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
