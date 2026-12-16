// Riquadri della fase "Prima" della Home del viaggio (1.97.0): prontezza
// voce per voce (✔/✖, tocco = sezione), prossime scadenze e avanzamento
// della Valigia (stessa barra delle checklist). Dati letti una volta
// (tripHomeBeforeProvider).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_focus.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/checklists/widgets/trip_checklist_progress.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_home_before_data.dart';
import 'trip_home_before_ready.dart';
import 'trip_home_tile.dart';
import 'trip_home_display_name.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class TripHomeBeforeTiles extends ConsumerWidget {
  const TripHomeBeforeTiles({super.key, required this.trip, required this.now});

  final Trip trip;
  final DateTime now;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final data = ref.watch(tripHomeBeforeProvider(trip.id)).asData?.value;
    if (data == null) return const SizedBox.shrink();
    void open(String page) => context.go('/trips/${trip.id}/more/$page');
    final nights = data.uncoveredNights(trip);
    final outbound = data.outbound(trip);
    final back = data.returnLeg(trip);
    // Which element counted: route (or carrier) and day.
    String leg(TripTransport t) => [
      if (t.route.isNotEmpty) t.route else ?t.carrier,
      AmaterasuDates.day(context, t.departureDate),
    ].join(' · ');
    final (done, total) = data.packing;
    Widget row(
      String key,
      bool ok,
      String text,
      String page, {
      String? focusId,
    }) => InkWell(
      key: Key('trip-home-ready-$key'),
      onTap: () => focusId == null
          ? open(page)
          : tripSectionGoTo(
              context,
              route: '/trips/${trip.id}/more/$page',
              id: focusId,
            ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AmaterasuSpacing.xs),
        child: Row(
          children: [
            Icon(
              ok ? Icons.check_circle_rounded : Icons.cancel_rounded,
              size: 18,
              color: ok ? AmaterasuColors.success : AmaterasuColors.error,
            ),
            const SizedBox(width: AmaterasuSpacing.sm),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(color: AmaterasuColors.textPrimary),
              ),
            ),
          ],
        ),
      ),
    );
    final deadlines = data.deadlines(now);
    String deadline(TripHomeDeadline d) => switch (d.kind) {
      TripHomeDeadlineKind.bookBy => l10n.tripHomeBookBy(
        AmaterasuDates.day(context, d.at),
        tripHomeDisplayName(d.name),
      ),
      TripHomeDeadlineKind.freeCancellation => l10n.tripHomeFreeCancel(
        AmaterasuDates.day(context, d.at),
        tripHomeDisplayName(d.name),
      ),
      TripHomeDeadlineKind.checkIn => l10n.tripHomeCheckIn(
        AmaterasuDates.day(context, d.at),
        tripHomeDisplayName(d.name),
      ),
    };
    return Column(
      children: [
        TripHomeTile(
          key: const Key('trip-home-ready'),
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.fact_check_rounded
              : Icons.fact_check_outlined),
          title: amaterasuPhasesV2Enabled
              ? l10n.tripHomeReadiness
              : l10n.tripHomeReadyTitle,
          trailing: amaterasuPhasesV2Enabled
              ? l10n.tripHomeReadyOf(data.readyCount(trip), tripHomeReadyTotal)
              : null,
          children: [
            row(
              'stays',
              nights == 0,
              nights == 0
                  ? l10n.tripHomeReadyStays
                  : l10n.tripHomeReadyStaysMissing(nights),
              'hotels',
            ),
            row(
              'outbound',
              outbound != null,
              outbound == null
                  ? l10n.tripHomeReadyOutbound
                  : l10n.tripHomeReadyWhich(
                      l10n.tripHomeReadyOutbound,
                      leg(outbound),
                    ),
              'transport',
              focusId: outbound?.id,
            ),
            row(
              'return',
              back != null,
              back == null
                  ? l10n.tripHomeReadyReturn
                  : l10n.tripHomeReadyWhich(
                      l10n.tripHomeReadyReturn,
                      leg(back),
                    ),
              'transport',
              focusId: back?.id,
            ),
            row(
              'packing',
              total > 0 && done == total,
              l10n.tripHomeReadyPacking,
              'checklists',
            ),
            row(
              'budget',
              data.hasPersonalBudget,
              l10n.tripHomeReadyBudget,
              'expenses',
            ),
          ],
        ),
        if (deadlines.isNotEmpty)
          TripHomeTile(
            key: const Key('trip-home-deadlines'),
            icon: (amaterasuRoundedIconsEnabled
                ? Icons.event_busy_rounded
                : Icons.event_busy_outlined),
            title: l10n.tripHomeDeadlinesTitle,
            children: [
              for (final d in deadlines)
                InkWell(
                  onTap: () => open(d.section),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AmaterasuSpacing.xs,
                    ),
                    child: Text(
                      deadline(d),
                      style: const TextStyle(
                        color: AmaterasuColors.textPrimary,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        if (total > 0)
          TripHomeTile(
            key: const Key('trip-home-packing'),
            icon: (amaterasuRoundedIconsEnabled
                ? Icons.luggage_rounded
                : Icons.luggage_outlined),
            title: l10n.tripHomePackingTitle,
            onTap: () => open('checklists'),
            children: [TripChecklistProgress(done: done, total: total)],
          ),
      ],
    );
  }
}
