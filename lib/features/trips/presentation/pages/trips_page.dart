// Pagina Viaggi: elenco dei viaggi dell'utente e creazione di un nuovo viaggio.
// Con amaterasuTripsListV2Enabled è come la tavola (trips_v2/).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'trips_v2/trips_v2_view.dart';

import 'package:amaterasutrip/core/widgets/layout/amaterasu_card_grid_sliver.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

import '../widgets/trip_card.dart';
import '../widgets/trip_card_for.dart';
import '../widgets/trip_section_title.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_tones.dart';

class TripsPage extends ConsumerWidget {
  const TripsPage({super.key});

  static const Color _backgroundColor = AmaterasuColors.surfaceBlack;
  static const Color _accentColor = AmaterasuColors.accentOrangeSoft;
  static const Color _titleColor = AmaterasuLegacyTones.cFFF4E9D8;
  static const Color _secondaryTextColor = AmaterasuLegacyTones.cFFB9AA9C;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final tripsAsync = ref.watch(userTripsProvider);

    return tripsAsync.when(
      data: (trips) {
        if (amaterasuTripsListV2Enabled) {
          return Scaffold(
            backgroundColor: AmaterasuColors.background,
            body: SafeArea(bottom: false, child: TripsV2View(trips: trips)),
          );
        }
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);

        final inProgressTrips = <Trip>[];
        final upcomingTrips = <Trip>[];
        final completedTrips = <Trip>[];

        for (final trip in trips) {
          switch (tripCardStatusOf(trip, today)) {
            case TripCardStatus.completed:
              completedTrips.add(trip);
            case TripCardStatus.upcoming:
              upcomingTrips.add(trip);
            case TripCardStatus.inProgress:
              inProgressTrips.add(trip);
          }
        }

        inProgressTrips.sort((a, b) => a.startDate.compareTo(b.startDate));
        upcomingTrips.sort((a, b) => a.startDate.compareTo(b.startDate));
        completedTrips.sort((a, b) => b.startDate.compareTo(a.startDate));

        return _buildTripsPage(
          context,
          l10n,
          today: today,
          inProgressTrips: inProgressTrips,
          upcomingTrips: upcomingTrips,
          completedTrips: completedTrips,
        );
      },
      loading: () => const Scaffold(
        backgroundColor: _backgroundColor,
        body: Center(child: AmaterasuLoader()),
      ),
      error: (error, stackTrace) => Scaffold(
        backgroundColor: _backgroundColor,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(AmaterasuSpacing.lg),
            child: Text(
              error.toString(),
              textAlign: TextAlign.center,
              style: const TextStyle(color: _titleColor),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTripsPage(
    BuildContext context,
    AppLocalizations l10n, {
    required DateTime today,
    required List<Trip> inProgressTrips,
    required List<Trip> upcomingTrips,
    required List<Trip> completedTrips,
  }) {
    final hasTrips =
        inProgressTrips.isNotEmpty ||
        upcomingTrips.isNotEmpty ||
        completedTrips.isNotEmpty;

    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        bottom: false,
        child: ScrollConfiguration(
          behavior: const _TripsScrollBehavior(),
          child: CustomScrollView(
            physics: const ClampingScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  AmaterasuSpacing.legacy20,
                  AmaterasuSpacing.legacy22,
                  AmaterasuSpacing.legacy20,
                  AmaterasuSpacing.sm,
                ),
                sliver: SliverToBoxAdapter(child: _buildHeader(context, l10n)),
              ),
              if (inProgressTrips.isNotEmpty) ...[
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(
                    AmaterasuSpacing.legacy20,
                    AmaterasuSpacing.lg,
                    AmaterasuSpacing.legacy20,
                    0,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: TripSectionTitle(
                      title: l10n.tripsInProgress,
                      icon: Icons.explore_rounded,
                      accentColor: _accentColor,
                    ),
                  ),
                ),
                _buildTripList(
                  context,
                  l10n,
                  trips: inProgressTrips,
                  status: TripCardStatus.inProgress,
                  today: today,
                ),
              ],
              if (upcomingTrips.isNotEmpty) ...[
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    AmaterasuSpacing.legacy20,
                    inProgressTrips.isNotEmpty ? 32 : AmaterasuSpacing.lg,
                    AmaterasuSpacing.legacy20,
                    0,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: TripSectionTitle(
                      title: l10n.tripsUpcoming,
                      icon: Icons.schedule_rounded,
                      accentColor: AmaterasuLegacyTones.cFFD7A05C,
                    ),
                  ),
                ),
                _buildTripList(
                  context,
                  l10n,
                  trips: upcomingTrips,
                  status: TripCardStatus.upcoming,
                  today: today,
                ),
              ],
              if (completedTrips.isNotEmpty) ...[
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    AmaterasuSpacing.legacy20,
                    inProgressTrips.isNotEmpty || upcomingTrips.isNotEmpty
                        ? 32
                        : AmaterasuSpacing.lg,
                    AmaterasuSpacing.legacy20,
                    0,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: TripSectionTitle(
                      title: l10n.tripsCompleted,
                      icon: Icons.history_rounded,
                      accentColor: _secondaryTextColor,
                    ),
                  ),
                ),
                _buildTripList(
                  context,
                  l10n,
                  trips: completedTrips,
                  status: TripCardStatus.completed,
                  today: today,
                ),
              ],
              if (!hasTrips)
                const SliverToBoxAdapter(
                  child: SizedBox(height: AmaterasuSpacing.xl),
                ),
              const SliverToBoxAdapter(child: SizedBox(height: 34)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTripList(
    BuildContext context,
    AppLocalizations l10n, {
    required List<Trip> trips,
    required TripCardStatus status,
    required DateTime today,
  }) {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.legacy20,
        AmaterasuSpacing.sm2,
        AmaterasuSpacing.legacy20,
        0,
      ),
      // 2 or 3 cards in a row on wider screens (step 5c, behind a switch).
      sliver: AmaterasuCardGridSliver(
        itemCount: trips.length,
        itemBuilder: (context, index) =>
            tripCardFor(context, trips[index], status: status, today: today),
        list: SliverList.separated(
          itemCount: trips.length,
          separatorBuilder: (context, index) =>
              const SizedBox(height: AmaterasuSpacing.md),
          itemBuilder: (context, index) {
            // Shared card (also on the global Home), unchanged.
            return tripCardFor(
              context,
              trips[index],
              status: status,
              today: today,
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppLocalizations l10n) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            l10n.tripsTitle,
            style: const TextStyle(
              color: _titleColor,
              fontSize: AmaterasuTextSize.legacy32,
              fontFamily: AmaterasuFonts.title,
              height: 1.05,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.9,
            ),
          ),
        ),
        const SizedBox(width: AmaterasuSpacing.sm),
        const SizedBox(width: AmaterasuSpacing.sm),
        Material(
          color: _accentColor,
          borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
          child: InkWell(
            onTap: () => context.push('/trips/create'),
            borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: AmaterasuSpacing.sm2,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.add_rounded,
                    color: AmaterasuLegacyTones.cFFFFF4E8,
                    size: 21,
                  ),
                  const SizedBox(width: AmaterasuSpacing.legacy7),
                  Text(
                    l10n.tripsNewTrip,
                    style: const TextStyle(
                      color: AmaterasuLegacyTones.cFFFFF4E8,
                      fontSize: AmaterasuTextSize.body,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _TripsScrollBehavior extends ScrollBehavior {
  const _TripsScrollBehavior();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }
}
