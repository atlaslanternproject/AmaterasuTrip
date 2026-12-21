// Home globale (1.95.0, COERENZA B1): saluto con lo username, il viaggio in
// corso o il prossimo (con il conto alla rovescia) in evidenza, poi gli
// altri viaggi non conclusi, "Nuovo viaggio", "Tutti i miei viaggi" e le
// Impostazioni. Nessuna email né identificativo a schermo. Le card sono le
// stesse di "I miei viaggi" (tripCardFor). Con amaterasuHomeV2Enabled è
// come la tavola Main (home_v2_view.dart).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:amaterasutrip/features/profile/providers/user_provider.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/trip_card.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/trip_card_for.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_empty.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import '../widgets/home_v2_view.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key, this.today});

  /// "Today" for the countdown; tests set it.
  final DateTime? today;

  static const _muted = TextStyle(color: AmaterasuColors.textSecondary);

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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final now = today ?? DateTime.now();
    final day = DateTime(now.year, now.month, now.day);
    final username = ref.watch(currentUserProfileProvider).value?.username;
    final trips = ref.watch(userTripsProvider);
    void create() => context.push('/trips/create');
    return Scaffold(
      backgroundColor: AmaterasuColors.page,
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AmaterasuLayout.listMaxWidth,
            ),
            child: ListView(
              key: const Key('home-page'),
              padding: const EdgeInsets.fromLTRB(
                AmaterasuSpacing.legacy20,
                AmaterasuSpacing.legacy22,
                AmaterasuSpacing.legacy20,
                AmaterasuSpacing.xl,
              ),
              children: amaterasuHomeV2Enabled
                  ? homeV2Children(
                      context,
                      username: username,
                      trips: trips.value,
                      now: now,
                    )
                  : [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              username == null || username.isEmpty
                                  ? l10n.homeGreetingNoName
                                  : l10n.homeGreeting(username),
                              style: const TextStyle(
                                color: AmaterasuColors.textPrimary,
                                fontSize: AmaterasuTextSize.legacy28,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          IconButton(
                            key: const Key('home-settings'),
                            tooltip: l10n.bottomBarSettings,
                            onPressed: () => context.go('/settings'),
                            icon: const Icon(
                              (amaterasuRoundedIconsEnabled
                                  ? Icons.settings_rounded
                                  : Icons.settings_outlined),
                              color: AmaterasuColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                      Text(l10n.homeSubtitle, style: _muted),
                      ...trips.when(
                        loading: () => [
                          const Padding(
                            padding: EdgeInsets.all(AmaterasuSpacing.xl),
                            child: Center(child: AmaterasuLoader()),
                          ),
                        ],
                        error: (_, _) => [
                          Padding(
                            padding: const EdgeInsets.only(
                              top: AmaterasuSpacing.legacy20,
                            ),
                            child: Text(l10n.homeTripsError, style: _muted),
                          ),
                        ],
                        data: (all) => _trips(context, l10n, all, day, create),
                      ),
                      const SizedBox(height: AmaterasuSpacing.legacy20),
                      AmaterasuButton.primary(
                        key: const Key('home-new'),
                        icon: Icons.add_rounded,
                        label: l10n.tripsNewTrip,
                        onPressed: create,
                      ),
                      const SizedBox(height: AmaterasuSpacing.legacy10),
                      AmaterasuButton.secondary(
                        key: const Key('home-all'),
                        icon: (amaterasuRoundedIconsEnabled
                            ? Icons.luggage_rounded
                            : Icons.luggage_outlined),
                        label: l10n.homeAllTrips,
                        onPressed: () => context.go('/trips'),
                      ),
                    ],
            ),
          ),
        ),
      ),
    );
  }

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
