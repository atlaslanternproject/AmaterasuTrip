// Pagina Hotel e alloggi del viaggio: elenco dei soggiorni con filtri e
// ordinamento, stato vuoto, avvisi delle notti senza alloggio e delle
// sovrapposizioni ed eliminazione
// (solo creatore o proprietario del viaggio).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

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
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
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
        defaultCurrency:
            amaterasuDefaultEntryCurrency(context) ?? trip?.currency ?? 'EUR',
        onSave: (stay) =>
            initial == null ? repository.create(stay) : repository.update(stay),
      );
      if (saved) {
        showAmaterasuMessageOn(messenger, l10n.staysSaved);
      }
    }

    return Scaffold(
      backgroundColor: AmaterasuColors.surfaceDeep,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AmaterasuSpacing.sm2,
                AmaterasuSpacing.sm2,
                AmaterasuSpacing.legacy20,
                AmaterasuSpacing.sm2,
              ),
              child: Row(
                children: [
                  IconButton(
                    tooltip: MaterialLocalizations.of(
                      context,
                    ).backButtonTooltip,
                    onPressed: () => context.go('/trips/$tripId/more'),
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: AmaterasuColors.textPrimary,
                    ),
                  ),
                  const SizedBox(width: AmaterasuSpacing.xs),
                  Expanded(
                    child: Text(
                      l10n.tripHotelsTitle,
                      style: const TextStyle(
                        color: AmaterasuColors.textPrimary,
                        fontSize: AmaterasuTextSize.display,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton.filled(
                    key: const Key('stays-add'),
                    tooltip: l10n.staysAdd,
                    style: IconButton.styleFrom(
                      backgroundColor: AmaterasuColors.accentBudget,
                    ),
                    onPressed: () => openEditor(),
                    icon: const Icon(
                      (amaterasuRoundedIconsEnabled
                          ? Icons.add_rounded
                          : Icons.add),
                    ),
                  ),
                ],
              ),
            ),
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
                    : TripStaysFilteredView(
                        stays: items,
                        today: today ?? DateTime.now(),
                        tripId: tripId,
                        uid: uid,
                        listOf: (shown, view) => TripStaysList(
                          stays: shown,
                          view: view,
                          guestNameOf: (guestUid) =>
                              names[guestUid] ?? l10n.staysFormerGuest,
                          canDelete: canDelete,
                          onEdit: openEditor,
                          onDelete: (stay) => confirmAndDeleteTripStay(
                            context,
                            repository,
                            stay,
                          ),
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
                          uncoveredNights: trip == null
                              ? const []
                              : TripStaysGaps.uncoveredNights(
                                  items,
                                  trip.start,
                                  trip.end,
                                ),
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
