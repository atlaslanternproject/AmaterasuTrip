// Parte di trip_overview_page.dart: stato del viaggio
// e messaggi.

part of 'trip_overview_page.dart';

class _NoOverscrollBehavior extends ScrollBehavior {
  const _NoOverscrollBehavior();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }
}

class _TripStatusChip extends StatelessWidget {
  const _TripStatusChip({required this.trip});

  final Trip trip;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final start = DateTime(
      trip.startDate.year,
      trip.startDate.month,
      trip.startDate.day,
    );

    final String label;
    final IconData icon;

    // Status volutamente invariati per ora.
    if (trip.status == TripStatus.closed) {
      label = l10n.tripsCompleted;
      icon = Icons.check_circle_outline_rounded;
    } else if (today.isBefore(start)) {
      label = l10n.tripsUpcoming;
      icon = Icons.schedule_rounded;
    } else if (amaterasuDuranteDopoEnabled &&
        today.isAfter(
          DateTime(trip.endDate.year, trip.endDate.month, trip.endDate.day),
        )) {
      // Ottavo giro, blocco J (G13): a finished trip is not "In corso".
      label = l10n.tripCoverEndedJ;
      icon = Icons.check_circle_outline_rounded;
    } else {
      label = l10n.tripsInProgress;
      icon = (amaterasuRoundedIconsEnabled
          ? Icons.local_fire_department_rounded
          : Icons.local_fire_department_outlined);
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AmaterasuSpacing.legacy11,
        vertical: AmaterasuSpacing.legacy6,
      ),
      decoration: BoxDecoration(
        color: AmaterasuLegacyVeils.cCC32150F,
        borderRadius: BorderRadius.circular(AmaterasuRadius.pill),
        border: Border.all(color: AmaterasuLegacyVeils.cAAFF7A3D),
        boxShadow: const [
          BoxShadow(color: AmaterasuLegacyVeils.c33FF6B32, blurRadius: 12),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AmaterasuLegacyTones.cFFFFA05E),
          const SizedBox(width: AmaterasuSpacing.legacy6),
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              color: AmaterasuLegacyTones.cFFFFC28F,
              fontSize: AmaterasuTextSize.legacy11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
          ),
        ],
      ),
    );
  }
}

class _TripOverviewMessage extends StatelessWidget {
  const _TripOverviewMessage({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AmaterasuSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 42, color: AmaterasuColors.accentBudget),
            const SizedBox(height: AmaterasuSpacing.legacy14),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AmaterasuColors.textSecondary,
                fontSize: AmaterasuTextSize.body,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
