// Home globale sul computer (settimo giro, blocco D, amaterasuHomeComputerEnabled):
// due colonne. A sinistra la Home di sempre (prossimo viaggio grande e gli
// altri viaggi); a destra il pannello "Cosa manca" del prossimo viaggio, con
// gli stessi riquadri di prontezza e scadenze della Home del viaggio.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_before_tiles.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'home_v2_view.dart';

class HomeComputerView extends StatelessWidget {
  const HomeComputerView({
    super.key,
    required this.username,
    required this.trips,
    required this.now,
  });

  final String? username;
  final List<Trip>? trips;
  final DateTime now;

  static const _padding = EdgeInsets.fromLTRB(
    AmaterasuSpacing.pageEdge,
    AmaterasuSpacing.legacy22,
    AmaterasuSpacing.pageEdge,
    AmaterasuSpacing.xl,
  );

  @override
  Widget build(BuildContext context) {
    final next = homeNextTripOf(trips, now);
    final list = ListView(
      key: const Key('home-page'),
      padding: _padding,
      children: homeV2Children(
        context,
        username: username,
        trips: trips,
        now: now,
      ),
    );
    return Align(
      // Giro 20 (S1): la Home app sta al centro, come le altre pagine.
      alignment: amaterasuPuntiMinoriEnabled
          ? Alignment.topCenter
          : AmaterasuLayout.listAlignment,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: next == null
              ? AmaterasuLayout.listMaxWidth
              : AmaterasuLayout.wideMaxWidth,
        ),
        child: next == null
            ? list
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: list),
                  SizedBox(
                    width: AmaterasuLayout.infoPanelWidth,
                    child: _HomeMissingPanel(trip: next, now: now),
                  ),
                ],
              ),
      ),
    );
  }
}

/// "Cosa manca": readiness and next deadlines of the next trip.
class _HomeMissingPanel extends StatelessWidget {
  const _HomeMissingPanel({required this.trip, required this.now});

  final Trip trip;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return ListView(
      key: const Key('home-missing'),
      padding: const EdgeInsets.fromLTRB(
        0,
        AmaterasuSpacing.legacy22,
        AmaterasuSpacing.pageEdge,
        AmaterasuSpacing.xl,
      ),
      children: [
        Text(
          l10n.homeMissingTitle,
          style: const TextStyle(
            color: AmaterasuColors.textPrimary,
            fontFamily: AmaterasuFonts.title,
            fontSize: AmaterasuTextSize.title,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          trip.name,
          style: const TextStyle(
            color: AmaterasuColors.textSecondary,
            fontSize: AmaterasuTextSize.bodySmall,
          ),
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        TripHomeBeforeTiles(trip: trip, now: now),
      ],
    );
  }
}
