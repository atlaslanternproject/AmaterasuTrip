// Home del viaggio (HOME-VIAGGIO.md): copertina invariata, poi la
// dashboard della fase (Prima, Durante, Dopo) con i riquadri in phases/.
// Dalla 1.96.0 niente riquadri che ripetono la barra inferiore.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/format/amaterasu_format.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'phases/trip_home_after_tiles.dart';
import 'phases/trip_home_before_numbers.dart';
import 'phases/trip_home_before_tiles.dart';
import 'phases/trip_home_countdown.dart';
import 'phases/trip_home_debts_tile.dart';
import 'phases/trip_home_during_tiles.dart';
import 'phases/trip_home_money_tiles.dart';
import 'phases/trip_home_phase.dart';
import 'phases/trip_home_travellers_line.dart';

import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_tones.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_veils.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_surfaces.dart';
import 'package:amaterasutrip/features/trips/models/trip_places.dart';

part 'trip_overview_page_hero.dart';
part 'trip_overview_page_hero_parts.dart';
part 'trip_overview_page_widgets.dart';

class TripOverviewPage extends ConsumerWidget {
  const TripOverviewPage({super.key, required this.tripId, this.now});

  final String tripId;

  /// "Now" for the phase; tests set it.
  final DateTime? now;

  static const Color _backgroundColor = AmaterasuColors.page;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final tripAsync = ref.watch(tripProvider(tripId));

    return Scaffold(
      backgroundColor: _backgroundColor,
      body: tripAsync.when(
        loading: () => const Center(child: AmaterasuLoader()),
        error: (error, stackTrace) => _TripOverviewMessage(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.error_rounded
              : Icons.error_outline),
          message: l10n.tripOverviewError,
        ),
        data: (trip) {
          if (trip == null) {
            return _TripOverviewMessage(
              icon: (amaterasuRoundedIconsEnabled
                  ? Icons.travel_explore_rounded
                  : Icons.travel_explore_outlined),
              message: l10n.tripOverviewNotFound,
            );
          }

          return _TripOverviewContent(trip: trip, now: now ?? DateTime.now());
        },
      ),
    );
  }
}

class _TripOverviewContent extends StatelessWidget {
  const _TripOverviewContent({required this.trip, required this.now});

  final Trip trip;
  final DateTime now;

  static const Color _titleColor = AmaterasuColors.textCream;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final phase = tripHomePhaseOf(trip, now);

    final hero = _tripHomeCover(
      context,
      _TripHero(
        trip: trip,
        onSettingsPressed: () {
          context.push('/trips/${trip.id}/settings');
        },
      ),
    );
    final content = <Widget>[
      Text(
        switch (phase) {
          TripHomePhase.before => l10n.tripHomeBefore,
          TripHomePhase.during => l10n.tripHomeDuring,
          TripHomePhase.after => l10n.tripHomeAfter,
        },
        key: Key('trip-home-phase-${phase.name}'),
        style: const TextStyle(
          color: _titleColor,
          fontSize: AmaterasuTextSize.legacy26,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.4,
        ),
      ),
      const SizedBox(height: AmaterasuSpacing.md),
      if (amaterasuPhasesV2Enabled && phase == TripHomePhase.before)
        TripHomeBeforeNumbers(trip: trip, now: now)
      // Nono giro, blocco E: during the trip one card "Oggi" only.
      else if (!(amaterasuDoppioniEnabled && phase == TripHomePhase.during))
        TripHomeCountdown(trip: trip, phase: phase, now: now),
      if (phase == TripHomePhase.before)
        TripHomeBeforeTiles(trip: trip, now: now),
      if (phase == TripHomePhase.during)
        TripHomeDuringTiles(
          tripId: trip.id,
          now: now,
          dayText: amaterasuDoppioniEnabled
              ? AppLocalizations.of(context)!.tripsDayProgress(
                  tripHomeDayOf(trip, now).$1,
                  tripHomeDayOf(trip, now).$2,
                )
              : null,
        ),
      if (phase == TripHomePhase.after) TripHomeAfterTiles(trip: trip),
      // Giro 11 (L, D15): no accounts card with a single traveller.
      if (!amaterasuPiccoli210Enabled || trip.memberUids.length > 1)
        TripHomeDebtsTile(tripId: trip.id, after: phase == TripHomePhase.after),
      if (phase != TripHomePhase.after)
        TripHomeMoneyTiles(
          tripId: trip.id,
          day: phase == TripHomePhase.during ? now : trip.startDate,
          during: phase == TripHomePhase.during,
        ),
    ];
    // Sesto giro (G8): with the compact cover the cover scrolls away with
    // the page; before, the cover stayed fixed above the list.
    if (amaterasuCopertinaCompattaEnabled) {
      return ScrollConfiguration(
        behavior: const _NoOverscrollBehavior(),
        child: ListView(
          physics: const ClampingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: AmaterasuSpacing.xl),
          children: [
            hero,
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AmaterasuSpacing.pageEdge,
                AmaterasuSpacing.lg,
                AmaterasuSpacing.pageEdge,
                0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: content,
              ),
            ),
          ],
        ),
      );
    }
    return Column(
      children: [
        // HERO FISSA:
        // è intenzionalmente FUORI dalla zona scrollabile.
        hero,

        // SOLO il contenuto sotto la Hero può scorrere.
        Expanded(
          child: ScrollConfiguration(
            behavior: const _NoOverscrollBehavior(),
            child: ListView(
              physics: const ClampingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(
                AmaterasuSpacing.pageEdge,
                AmaterasuSpacing.lg,
                AmaterasuSpacing.pageEdge,
                AmaterasuSpacing.xl,
              ),
              children: content,
            ),
          ),
        ),
      ],
    );
  }
}
