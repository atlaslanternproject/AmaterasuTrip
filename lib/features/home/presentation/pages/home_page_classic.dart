// Home globale classica (prima della tavola Main): titolo dorato delle
// sezioni e le card del viaggio in corso o del prossimo, poi gli altri non
// conclusi. Spostata qui dal settimo giro per tenere la pagina corta.

part of 'home_page.dart';

extension _HomePageClassic on HomePage {
  Widget _title(String text) => Padding(
    padding: const EdgeInsets.only(
      top: AmaterasuSpacing.legacy20,
      bottom: AmaterasuSpacing.legacy10,
    ),
    child: Text(
      text,
      style: const TextStyle(
        color: AmaterasuColors.accentGold,
        fontSize: AmaterasuTextSize.section,
        fontWeight: FontWeight.w700,
      ),
    ),
  );

  /// The trip in progress or the next one first, then the others not done.
  List<Widget> _trips(
    BuildContext context,
    AppLocalizations l10n,
    List<Trip> all,
    DateTime day,
    VoidCallback create,
  ) {
    final open = [
      for (final t in all)
        if (tripCardStatusOf(t, day) != TripCardStatus.completed) t,
    ]..sort((a, b) => a.startDate.compareTo(b.startDate));
    if (open.isEmpty) {
      return [
        const SizedBox(height: AmaterasuSpacing.legacy20),
        TripSectionEmpty(
          keyPrefix: 'home',
          keepButton: true,
          icon: Icons.flight_takeoff_rounded,
          text: l10n.homeNoTrips,
          addLabel: l10n.tripsNewTrip,
          onAdd: create,
        ),
      ];
    }
    final first = open.first;
    final status = tripCardStatusOf(first, day);
    final start = DateTime(
      first.startDate.year,
      first.startDate.month,
      first.startDate.day,
    );
    return [
      _title(
        status == TripCardStatus.inProgress
            ? l10n.homeNowTrip
            : l10n.homeNextTrip,
      ),
      if (status == TripCardStatus.upcoming)
        Padding(
          padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm),
          child: Text(
            l10n.homeCountdown(start.difference(day).inDays),
            key: const Key('home-countdown'),
            style: const TextStyle(
              color: AmaterasuColors.textPrimary,
              fontSize: AmaterasuTextSize.legacy15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      tripCardFor(context, first, status: status, today: day),
      if (open.length > 1) ...[
        _title(l10n.homeOtherTrips),
        for (final t in open.skip(1).take(3)) ...[
          tripCardFor(context, t, status: tripCardStatusOf(t, day), today: day),
          const SizedBox(height: AmaterasuSpacing.sm2),
        ],
      ],
    ];
  }
}
