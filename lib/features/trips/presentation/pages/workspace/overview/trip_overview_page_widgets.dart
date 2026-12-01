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
    } else {
      label = l10n.tripsInProgress;
      icon = Icons.local_fire_department_outlined;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xCC32150F),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xAAFF7A3D)),
        boxShadow: const [BoxShadow(color: Color(0x33FF6B32), blurRadius: 12)],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: const Color(0xFFFFA05E)),
          const SizedBox(width: 6),
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              color: Color(0xFFFFC28F),
              fontSize: 11,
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
            const SizedBox(height: 14),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AmaterasuColors.textSecondary,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
