// Pagina Viaggi: la pagina con i gruppi di viaggi e le card di un gruppo
// (parte di trips_page.dart; testata in trips_page_header.dart).

part of 'trips_page.dart';

extension _TripsPageParts on TripsPage {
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
      backgroundColor: TripsPage._backgroundColor,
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
                      accentColor: TripsPage._accentColor,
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
                    inProgressTrips.isNotEmpty
                        ? AmaterasuSpacing.xl
                        : AmaterasuSpacing.lg,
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
                        ? AmaterasuSpacing.xl
                        : AmaterasuSpacing.lg,
                    AmaterasuSpacing.legacy20,
                    0,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: TripSectionTitle(
                      title: l10n.tripsCompleted,
                      icon: Icons.history_rounded,
                      accentColor: TripsPage._secondaryTextColor,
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
              const SliverToBoxAdapter(
                child: SizedBox(height: AmaterasuSpacing.legacy34),
              ),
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
              const SizedBox(height: AmaterasuSpacing.cardGap),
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
}
