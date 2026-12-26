// "I miei viaggi" come la tavola Viaggi (amaterasuTripsListV2Enabled):
// titolo con il riepilogo, "Nuovo viaggio", i Filtri con Card / Elenco, poi
// i gruppi In corso e prossimi, Conclusi e Archivio. Card = la card comune
// con la copertina (TripCoverCard, come la Home); Elenco = una riga.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_card_grid_sliver.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_view.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../../widgets/trip_card.dart';
import '../../widgets/trip_card_for.dart';
import '../../widgets/trip_cover_card.dart';
import '../../widgets/trip_section_title.dart';
import 'trip_list_row.dart';
import 'trips_v2_groups.dart';
import 'trips_v2_empty_group.dart';
import 'trips_v2_toolbar.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_add_button.dart';

class TripsV2View extends StatefulWidget {
  const TripsV2View({super.key, required this.trips});

  final List<Trip> trips;

  @override
  State<TripsV2View> createState() => _TripsV2ViewState();
}

class _TripsV2ViewState extends State<TripsV2View> {
  TripsV2Group? _show;
  TripSectionView _view = TripSectionView.cards;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final groups = tripsV2Groups(widget.trips, today);
    final planned = groups[TripsV2Group.now]!
        .where((t) => tripsV2DaysTo(t, today) > 0)
        .length;
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            AmaterasuSpacing.md,
            AmaterasuSpacing.lg,
            AmaterasuSpacing.md,
            AmaterasuSpacing.md,
          ),
          sliver: SliverToBoxAdapter(
            child: _header(l10n, widget.trips.length, planned),
          ),
        ),
        SliverToBoxAdapter(
          child: TripsV2Toolbar(
            show: _show,
            view: _view,
            onShow: (show) => setState(() => _show = show),
            onView: (view) => setState(() => _view = view),
          ),
        ),
        for (final group in TripsV2Group.values)
          if ((_show == null || _show == group) &&
              groups[group]!.isNotEmpty) ...[
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AmaterasuSpacing.md,
                AmaterasuSpacing.lg,
                AmaterasuSpacing.md,
                AmaterasuSpacing.sm2,
              ),
              sliver: SliverToBoxAdapter(child: _title(l10n, group)),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(
                horizontal: AmaterasuSpacing.md,
              ),
              sliver: _trips(groups[group]!, group, today),
            ),
          ],
        if (amaterasuViaggiGruppoVuotoEnabled &&
            _show != null &&
            groups[_show]!.isEmpty)
          SliverToBoxAdapter(
            child: TripsV2EmptyGroup(
              onShowAll: () => setState(() => _show = null),
            ),
          ),
        const SliverToBoxAdapter(child: SizedBox(height: AmaterasuSpacing.xl)),
      ],
    );
  }

  Widget _header(AppLocalizations l10n, int count, int planned) => Row(
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.tripsTitle,
              style: const TextStyle(
                color: AmaterasuColors.textPrimary,
                fontFamily: AmaterasuFonts.title,
                fontSize: AmaterasuTextSize.display,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              l10n.tripsSummary(count, planned),
              key: const Key('trips-summary'),
              style: const TextStyle(
                color: AmaterasuColors.textSecondary,
                fontSize: AmaterasuTextSize.bodySmall,
              ),
            ),
          ],
        ),
      ),
      // Ottavo giro, blocco I: on the phone the common "+" at the bottom.
      if (!amaterasuAncoraVeriEnabled)
        AmaterasuButton.primary(
          key: const Key('trips-new'),
          label: l10n.tripsNewTrip,
          icon: Icons.add_rounded,
          onPressed: () => context.push('/trips/create'),
        )
      else
        ?amaterasuHeaderAdd(
          context,
          keyPrefix: 'trips',
          label: l10n.tripsNewTrip,
          onAdd: () => context.push('/trips/create'),
          adaptive: true,
        ),
    ],
  );

  Widget _title(AppLocalizations l10n, TripsV2Group group) => TripSectionTitle(
    title: switch (group) {
      TripsV2Group.now => l10n.tripsGroupNow,
      TripsV2Group.done => l10n.tripsCompleted,
      TripsV2Group.archive => l10n.tripsGroupArchive,
    },
    icon: switch (group) {
      TripsV2Group.now => Icons.explore_rounded,
      TripsV2Group.done => Icons.history_rounded,
      TripsV2Group.archive => Icons.inventory_2_rounded,
    },
    accentColor: AmaterasuColors.accentBudget,
  );

  Widget _trips(List<Trip> trips, TripsV2Group group, DateTime today) {
    if (_view == TripSectionView.list) {
      return SliverList.separated(
        itemCount: trips.length,
        separatorBuilder: (_, _) =>
            const SizedBox(height: AmaterasuSpacing.cardGap),
        itemBuilder: (context, i) => TripListRow(trip: trips[i], today: today),
      );
    }
    // Sesto giro, blocco E: la stessa card della Home.
    Widget card(BuildContext context, int i) => amaterasuViaggiCardEnabled
        ? TripCoverCard(trip: trips[i], today: today)
        : tripCardFor(
            context,
            trips[i],
            status: group == TripsV2Group.now
                ? tripCardStatusOf(trips[i], today)
                : TripCardStatus.completed,
            today: today,
          );
    return AmaterasuCardGridSliver(
      alignStart: amaterasuBordiLancioEnabled,
      itemCount: trips.length,
      itemBuilder: card,
      list: SliverList.separated(
        itemCount: trips.length,
        separatorBuilder: (_, _) =>
            const SizedBox(height: AmaterasuSpacing.cardGap),
        itemBuilder: card,
      ),
    );
  }
}
