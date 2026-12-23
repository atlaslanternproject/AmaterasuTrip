// Pagina Viaggi: elenco dei viaggi dell'utente e creazione di un nuovo viaggio.
// Con amaterasuTripsListV2Enabled è come la tavola (trips_v2/).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'trips_v2/trips_v2_view.dart';

import 'package:amaterasutrip/core/widgets/layout/amaterasu_card_grid_sliver.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/widgets/feedback/amaterasu_error_box.dart';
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
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_add_button.dart';

part 'trips_page_header.dart';
part 'trips_page_parts.dart';

class TripsPage extends ConsumerWidget {
  const TripsPage({super.key});

  static const Color _backgroundColor = AmaterasuColors.pageBlack;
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
            // Ottavo giro, blocco I: the common 60x60 "+" on the phone.
            floatingActionButton: amaterasuAncoraVeriEnabled
                ? amaterasuFloatingAdd(
                    context,
                    keyPrefix: 'trips',
                    label: l10n.tripsNewTrip,
                    onAdd: () => context.push('/trips/create'),
                    adaptive: true,
                  )
                : null,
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
            // Sesto giro, decisione 2: errore comune con Hikari; il
            // messaggio tecnico solo dietro "Dettagli".
            child: amaterasuViaggiCardEnabled
                ? AmaterasuErrorBox(
                    key: const Key('trips-load-error'),
                    message: l10n.tripsLoadFailed,
                    code: error.toString(),
                    hikari: true,
                    codeClosed: true,
                    onRetry: () => ref.invalidate(userTripsProvider),
                  )
                : Text(
                    error.toString(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: _titleColor),
                  ),
          ),
        ),
      ),
    );
  }
}
