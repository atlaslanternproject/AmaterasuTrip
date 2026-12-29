// Voci della barra del viaggio per fase (passo 6j e 6t, dietro
// amaterasuPhaseNavigationEnabled), scritte UNA volta e usate dalla barra in
// basso e da quella laterale. Prima: le voci di oggi (Viaggio, Itinerario,
// Bucket list, Altro). Durante: Oggi, Mappa, Al volo, Itinerario, Altro.
// Dopo: Riepilogo, Ricordi, Conti, Altro. Nessuna funzione sparisce: il
// resto è in Altro. La fase la decidono le date (trip_home_phase.dart).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/widgets/navigation/amaterasu_nav_destinations.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_phase.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripPhaseVoice {
  const TripPhaseVoice(this.destination, {this.route, this.quickAdd = false});

  final AmaterasuNavDestination destination;

  /// Where the voice goes (`$tripId` already in it); null for "Al volo".
  final String? route;

  /// "Al volo": opens the quick add instead of a page.
  final bool quickAdd;
}

AmaterasuNavDestination _d(IconData icon, IconData on, String label) =>
    AmaterasuNavDestination(icon: icon, selectedIcon: on, label: label);

/// The voices of [phase]; null before the trip (the voices of today).
List<TripPhaseVoice>? tripPhaseVoices(
  AppLocalizations l10n,
  TripHomePhase phase,
  String tripId,
) {
  final more = TripPhaseVoice(
    _d(Icons.more_horiz_rounded, Icons.more_horiz_rounded, l10n.tripNavMore),
    route: '/trips/$tripId/more',
  );
  return switch (phase) {
    TripHomePhase.before => null,
    TripHomePhase.during => [
      TripPhaseVoice(
        _d(Icons.today_outlined, Icons.today_rounded, l10n.tripNavToday),
        route: '/trips/$tripId',
      ),
      TripPhaseVoice(
        _d(Icons.map_outlined, Icons.map_rounded, l10n.tripNavMap),
        route: '/trips/$tripId/more/map',
      ),
      TripPhaseVoice(
        _d(
          Icons.add_circle_outline_rounded,
          Icons.add_circle_rounded,
          l10n.tripNavQuick,
        ),
        quickAdd: true,
      ),
      TripPhaseVoice(
        _d(Icons.route_outlined, Icons.route_rounded, l10n.tripNavItinerary),
        route: '/trips/$tripId/itinerary',
      ),
      more,
    ],
    TripHomePhase.after => [
      TripPhaseVoice(
        _d(
          Icons.auto_awesome_outlined,
          Icons.auto_awesome_rounded,
          l10n.tripNavSummary,
        ),
        route: '/trips/$tripId',
      ),
      TripPhaseVoice(
        _d(
          Icons.photo_library_outlined,
          Icons.photo_library_rounded,
          l10n.tripNavMemories,
        ),
        route: '/trips/$tripId/more/memories',
      ),
      TripPhaseVoice(
        _d(
          Icons.account_balance_wallet_outlined,
          Icons.account_balance_wallet_rounded,
          l10n.tripNavAccounts,
        ),
        // Giro 20 (punto 18): Conti, not the list of expenses.
        route: amaterasuPulsantiVeriEnabled
            ? '/trips/$tripId/more/expenses?view=conti'
            : '/trips/$tripId/more/expenses',
      ),
      more,
    ],
  };
}

/// The voice lit for [location]: the page itself, else "Altro" (last).
int tripPhaseSelected(List<TripPhaseVoice> voices, String location) {
  for (final (i, v) in voices.indexed) {
    if (v.route != null &&
        v.route != voices.last.route &&
        (v.route == location || v.route!.split('?').first == location)) {
      return i;
    }
  }
  return voices.length - 1;
}

/// Giro 20 (punto 52): without [canAdd] (Solo lettura) no "Al volo".
List<TripPhaseVoice>? tripPhaseVoicesFor(
  List<TripPhaseVoice>? voices, {
  required bool canAdd,
}) => voices == null || canAdd
    ? voices
    : [
        for (final v in voices)
          if (!v.quickAdd) v,
      ];
