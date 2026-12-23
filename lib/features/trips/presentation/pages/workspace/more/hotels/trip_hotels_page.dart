// Pagina Hotel e alloggi del viaggio: elenco dei soggiorni con filtri e
// ordinamento, stato vuoto, avvisi delle notti senza alloggio e delle
// sovrapposizioni ed eliminazione
// (solo creatore o proprietario del viaggio).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/trip_can_gate.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_nights.dart';
import 'package:amaterasutrip/features/trips/transports/providers/trip_transports_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_entry_currency.dart';
import 'package:amaterasutrip/core/places/amaterasu_place_providers.dart';
import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stays_gaps.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'editor/trip_stay_editor_dialog.dart';
import 'widgets/trip_stay_delete.dart';
import 'widgets/trip_stay_expense_button.dart';
import 'widgets/trip_stay_expense_footer.dart';
import 'widgets/trip_stays_empty.dart';
import 'widgets/trip_stays_filtered_view.dart';
import 'widgets/trip_stays_list.dart';
import 'widgets/trip_hotels_header.dart';
import 'trip_hotels_summary.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_list_page.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_add_button.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_dates.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';

class TripHotelsPage extends ConsumerWidget {
  const TripHotelsPage({
    super.key,
    required this.tripId,
    this.launch,
    this.today,
  });

  final String tripId;

  /// "Today" for the upcoming / past filter; tests set it.
  final DateTime? today;

  /// Replaces url_launcher in tests.
  final AmaterasuLaunch? launch;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final stays = ref.watch(tripStaysProvider(tripId));
    final repository = ref.watch(tripStaysRepositoryProvider);
    final ownerUid = ref.watch(tripStaysOwnerUidProvider(tripId));
    final names = ref.watch(tripStaysMemberNamesProvider(tripId));
    final uid = repository.currentUid;
    final trip = ref.watch(tripStaysTripInfoProvider(tripId));
    // Blocco E: le notti passate in viaggio non sono scoperte.
    final transit = amaterasuTripDataV2Enabled
        ? tripTransportNights(
            ref.watch(tripTransportsProvider(tripId)).value ?? const [],
          )
        : const <DateTime>{};

    bool canDelete(TripStay stay) =>
        uid != null && (uid == stay.createdByUid || uid == ownerUid);

    Future<void> openEditor([TripStay? initial]) async {
      if (uid == null) return;
      final messenger = ScaffoldMessenger.of(context);
      final saved = await showTripStayEditor(
        context,
        tripId: tripId,
        authorUid: uid,
        memberNames: names,
        places: ref.read(amaterasuPlaceSearchProvider),
        placeInfo: ref.read(amaterasuPlaceInfoProvider),
        initial: initial,
        // Ottavo giro, blocco D: la prima notte senza alloggio.
        suggested:
            amaterasuNuovoAlloggioEnabled && initial == null && trip != null
            ? TripStaysGaps.firstGap(
                stays.value ?? const [],
                trip.start,
                trip.end,
                inTransit: transit,
              )
            : null,
        defaultCurrency:
            amaterasuDefaultEntryCurrency(context) ?? trip?.currency ?? 'EUR',
        onSave: (stay) =>
            initial == null ? repository.create(stay) : repository.update(stay),
      );
      if (saved) {
        showAmaterasuMessageOn(messenger, l10n.staysSaved);
      }
    }

    Widget filtered(List<TripStay> items) => TripStaysFilteredView(
      stays: items,
      today: today ?? DateTime.now(),
      tripId: tripId,
      uid: uid,
      listOf: (shown, view) => TripStaysList(
        stays: shown,
        view: view,
        guestNameOf: (guestUid) => names[guestUid] ?? l10n.staysFormerGuest,
        canDelete: canDelete,
        onEdit: openEditor,
        onDelete: (stay) => confirmAndDeleteTripStay(context, repository, stay),
        footerOf: (stay) => TripStayExpenseFooter(
          stay: stay,
          api: ref.watch(tripStaysBudgetApiProvider(tripId)),
          repository: repository,
        ),
        expenseOf: (stay) => TripStayExpenseButton(
          stay: stay,
          api: ref.watch(tripStaysBudgetApiProvider(tripId)),
          repository: repository,
        ),
        launch: launch,
        today: today,
        totalNights: trip == null
            ? 0
            : TripStayDates.nights(trip.start, trip.end),
        uncoveredNights: trip == null
            ? const []
            : TripStaysGaps.uncoveredNights(
                items,
                trip.start,
                trip.end,
                inTransit: transit,
              ),
      ),
    );
    final header = TripHotelsHeader(
      tripId: tripId,
      onAdd: () => openEditor(),
      summary: tripHotelsSummary(l10n, stays.value, trip, transit),
    );
    // Settimo giro, blocco B: the common list page, like every section.
    if (amaterasuPiuFiltriEnabled) {
      return AmaterasuListPage<TripStay>(
        header: header,
        items: stays,
        errorText: l10n.staysLoadError,
        onAdd: () => openEditor(),
        // Giro 11 (G): not for "Solo lettura".
        floatingAdd: TripCanGate.wrap(
          tripId,
          TripAction.addEdit,
          amaterasuFloatingAdd(
            context,
            keyPrefix: 'stays',
            label: l10n.staysAdd,
            onAdd: () => openEditor(),
          ),
        ),
        maxWidth: AmaterasuLayout.wideMaxWidth,
        empty: TripStaysEmpty(onAdd: () => openEditor()),
        body: filtered,
      );
    }
    return Scaffold(
      backgroundColor: AmaterasuColors.page,
      // Settimo giro, blocco A: the common "+" at the bottom on the phone.
      floatingActionButton: amaterasuModuliAllineatiEnabled
          ? amaterasuFloatingAdd(
              context,
              keyPrefix: 'stays',
              label: l10n.staysAdd,
              onAdd: () => openEditor(),
            )
          : null,
      body: SafeArea(
        child: Column(
          children: [
            header,
            Expanded(
              child: stays.when(
                loading: () => const Center(child: AmaterasuLoader()),
                error: (_, _) => Center(
                  child: Text(
                    l10n.staysLoadError,
                    style: const TextStyle(
                      color: AmaterasuColors.textSecondary,
                    ),
                  ),
                ),
                data: (items) => items.isEmpty
                    ? TripStaysEmpty(onAdd: () => openEditor())
                    : filtered(items),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
