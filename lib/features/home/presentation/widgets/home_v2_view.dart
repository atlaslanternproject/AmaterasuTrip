// Home globale come la tavola Main (amaterasuHomeV2Enabled): saluto per ora
// del giorno e "Ciao, username" in serif, la card "Prossimo viaggio", poi
// "Gli altri viaggi" (righe di "I miei viaggi", anche i conclusi) con
// "Nuovo viaggio" a destra e "Tutti i miei viaggi" in fondo (dal sesto giro
// solo se ci sono altri viaggi da vedere; elenco vuoto con una frase, dal
// settimo giro una riga di Hikari).

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_hikari_note.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_group_label.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/trips_v2/trip_list_row.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/trips_v2/trips_v2_groups.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_empty.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'home_next_trip.dart';

/// "Buongiorno" until 12, "Buon pomeriggio" until 18, then "Buonasera";
/// giro 11 (L, S2): before 5 in the night still "Buonasera".
String homeGreetingOf(AppLocalizations l10n, DateTime now) =>
    amaterasuPiccoli210Enabled && now.hour < 5
    ? l10n.homeGoodEvening
    : now.hour < 12
    ? l10n.homeGoodMorning
    : now.hour < 18
    ? l10n.homeGoodAfternoon
    : l10n.homeGoodEvening;

/// The trip in progress or the next one (null while loading or without).
Trip? homeNextTripOf(List<Trip>? trips, DateTime now) => trips == null
    ? null
    : tripsV2Groups(
        trips,
        DateTime(now.year, now.month, now.day),
      )[TripsV2Group.now]!.firstOrNull;

List<Widget> homeV2Children(
  BuildContext context, {
  required String? username,
  required List<Trip>? trips,
  required DateTime now,
}) {
  final l10n = AppLocalizations.of(context)!;
  final today = DateTime(now.year, now.month, now.day);
  final groups = trips == null ? null : tripsV2Groups(trips, today);
  final next = groups?[TripsV2Group.now]!.firstOrNull;
  final others = [
    ...?groups?[TripsV2Group.now]!.skip(1),
    ...?groups?[TripsV2Group.done],
  ].take(4).toList();
  void create() => context.push('/trips/create');
  final shown = (next == null ? 0 : 1) + others.length;
  final more = !amaterasuViaggiCardEnabled || (trips?.length ?? 0) > shown;
  return [
    Text(
      homeGreetingOf(l10n, now),
      style: const TextStyle(
        color: AmaterasuColors.textSecondary,
        fontSize: AmaterasuTextSize.bodySmall,
      ),
    ),
    Text(
      username == null || username.isEmpty
          ? l10n.homeGreetingNoName
          : l10n.homeGreeting(username),
      style: const TextStyle(
        color: AmaterasuColors.textPrimary,
        fontFamily: AmaterasuFonts.title,
        fontSize: AmaterasuTextSize.display,
        fontWeight: FontWeight.w700,
      ),
    ),
    const SizedBox(height: AmaterasuSpacing.lg),
    if (next != null) ...[
      _title(l10n.homeNextTripTitle),
      HomeNextTrip(trip: next, today: today),
    ] else if (trips != null)
      TripSectionEmpty(
        keyPrefix: 'home',
        keepButton: true,
        icon: Icons.flight_takeoff_rounded,
        text: l10n.homeNoTrips,
        addLabel: l10n.tripsNewTrip,
        onAdd: create,
      ),
    const SizedBox(height: AmaterasuSpacing.lg),
    Row(
      children: [
        Expanded(child: _title(l10n.homeOtherTripsTitle)),
        // Giro 20 (S7): a real button, not a text link.
        if (amaterasuPuntiMinoriEnabled)
          AmaterasuButton.secondary(
            key: const Key('home-new'),
            onPressed: create,
            icon: Icons.add_rounded,
            label: l10n.tripsNewTrip,
          )
        else
          TextButton.icon(
            key: const Key('home-new'),
            onPressed: create,
            icon: const Icon(Icons.add_rounded),
            label: Text(l10n.tripsNewTrip),
          ),
      ],
    ),
    for (final trip in others) ...[
      TripListRow(trip: trip, today: today),
      const SizedBox(height: AmaterasuSpacing.sm),
    ],
    if (amaterasuHomeComputerEnabled && next != null && others.isEmpty)
      KeyedSubtree(
        key: const Key('home-others-none'),
        child: AmaterasuHikariNote(
          text: l10n.homeOtherTripsHikari,
          named: !amaterasuPuntiMinoriEnabled,
        ),
      )
    else if (amaterasuViaggiCardEnabled && trips != null && others.isEmpty)
      Text(
        l10n.homeOtherTripsNone,
        key: const Key('home-others-none'),
        style: const TextStyle(
          color: AmaterasuColors.textMuted,
          fontSize: AmaterasuTextSize.bodySmall,
        ),
      ),
    if (more) ...[
      const SizedBox(height: AmaterasuSpacing.md),
      AmaterasuButton.secondary(
        key: const Key('home-all'),
        icon: Icons.luggage_rounded,
        label: l10n.homeAllTrips,
        onPressed: () => context.go('/trips'),
      ),
    ],
  ];
}

Widget _title(String text) => amaterasuTitoliNomiEnabled
    ? AmaterasuGroupLabel(text)
    : Padding(
        padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm),
        child: Text(
          text,
          style: const TextStyle(
            color: AmaterasuColors.textPrimary,
            fontSize: AmaterasuTextSize.section,
            fontWeight: FontWeight.w700,
          ),
        ),
      );
