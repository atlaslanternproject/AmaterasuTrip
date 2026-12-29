// Riquadro "Oggi" della fase "Durante" (1.98.0): gli impegni di oggi in
// ordine di orario, con il prossimo evento evidenziato; un tocco apre la
// sezione (le voci libere aprono l'Itinerario). Con amaterasuPhasesV2Enabled
// il prossimo evento ha "Indicazioni" (Google Maps, tavola TripDurante).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/core/links/amaterasu_web_link.dart';
import 'trip_home_during_data.dart';
import 'trip_home_tile.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';

class TripHomeTodayTile extends StatelessWidget {
  const TripHomeTodayTile({
    super.key,
    required this.tripId,
    required this.data,
    required this.now,
    this.dayText,
  });

  /// Nono giro, blocco E: "Giorno 3 di 10" on top (one card "Oggi").
  final String? dayText;

  final String tripId;
  final TripHomeDuring data;
  final DateTime now;

  static IconData _icon(TripHomeTodayKind kind) => switch (kind) {
    TripHomeTodayKind.checkIn => Icons.login_rounded,
    TripHomeTodayKind.checkOut => Icons.logout_rounded,
    TripHomeTodayKind.transport =>
      (amaterasuRoundedIconsEnabled
          ? Icons.directions_transit_rounded
          : Icons.directions_transit_outlined),
    TripHomeTodayKind.reservation =>
      (amaterasuRoundedIconsEnabled
          ? Icons.confirmation_number_rounded
          : Icons.confirmation_number_outlined),
    TripHomeTodayKind.restaurant =>
      (amaterasuRoundedIconsEnabled
          ? Icons.restaurant_rounded
          : Icons.restaurant_outlined),
    TripHomeTodayKind.itinerary =>
      (amaterasuRoundedIconsEnabled
          ? Icons.route_rounded
          : Icons.route_outlined),
  };

  String _label(AppLocalizations l10n, TripHomeTodayEntry e) =>
      switch (e.kind) {
        TripHomeTodayKind.checkIn => l10n.tripHomeTodayCheckIn(e.name),
        TripHomeTodayKind.checkOut => l10n.tripHomeTodayCheckOut(e.name),
        _ => e.name,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final today = data.today(now);
    final next = TripHomeDuring.next(today, now);
    void open(String page) => context.go(
      page.isEmpty ? '/trips/$tripId/itinerary' : '/trips/$tripId/more/$page',
    );
    return TripHomeTile(
      key: const Key('trip-home-today'),
      icon: (amaterasuRoundedIconsEnabled
          ? Icons.today_rounded
          : Icons.today_outlined),
      title: l10n.tripHomeTodayTitle,
      children: [
        if (dayText case final text?)
          Padding(
            padding: const EdgeInsets.only(bottom: AmaterasuSpacing.xs),
            child: Text(
              text,
              key: const Key('trip-home-day'),
              style: const TextStyle(
                color: AmaterasuColors.accentGold,
                fontSize: AmaterasuTextSize.number,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        if (today.isEmpty)
          Text(
            l10n.tripHomeTodayEmpty,
            style: const TextStyle(color: AmaterasuColors.textSecondary),
          ),
        if (next != null)
          Padding(
            padding: const EdgeInsets.only(bottom: AmaterasuSpacing.legacy6),
            child: Text(
              l10n.tripHomeNext(next.time!, _label(l10n, next)),
              key: const Key('trip-home-next'),
              style: const TextStyle(
                color: AmaterasuColors.accentGold,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        if (next != null &&
            amaterasuPhasesV2Enabled &&
            (!amaterasuPulsantiVeriEnabled || next.place != null))
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              key: const Key('trip-home-directions'),
              icon: const Icon(Icons.directions_rounded),
              label: Text(l10n.tripHomeDirections),
              onPressed: () => AmaterasuLinkOpener.openMaps(
                context,
                AmaterasuWebLink.directionsTo(next.place ?? next.name),
                failedMessage: l10n.commonLinkOpenFailed,
              ),
            ),
          ),
        for (final e in today)
          InkWell(
            onTap: () => open(e.page),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: AmaterasuSpacing.xs,
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 52,
                    child: Text(
                      e.time ?? '–',
                      style: const TextStyle(
                        color: AmaterasuColors.textSecondary,
                      ),
                    ),
                  ),
                  Icon(
                    _icon(e.kind),
                    size: 18,
                    color: AmaterasuColors.accentBudget,
                  ),
                  const SizedBox(width: AmaterasuSpacing.sm),
                  Expanded(
                    child: Text(
                      _label(l10n, e),
                      style: TextStyle(
                        color: AmaterasuColors.textPrimary,
                        fontWeight: identical(e, next)
                            ? FontWeight.w700
                            : FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
