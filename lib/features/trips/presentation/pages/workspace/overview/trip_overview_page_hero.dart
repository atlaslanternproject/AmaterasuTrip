// Parte di trip_overview_page.dart: grande intestazione con copertina,
// titolo e date.

part of 'trip_overview_page.dart';

class _TripHero extends StatelessWidget {
  const _TripHero({required this.trip, required this.onSettingsPressed});

  final Trip trip;
  final VoidCallback onSettingsPressed;

  static const Color _accentColor = AmaterasuColors.accentOrangeBright;
  static const Color _titleColor = AmaterasuLegacyTones.cFFFFF4E7;
  static const Color _secondaryTextColor = AmaterasuLegacyTones.cFFE0CDBA;

  @override
  Widget build(BuildContext context) {
    final coverUrl = trip.coverUrl?.trim();
    final hasCover = coverUrl != null && coverUrl.isNotEmpty;
    final topSafePadding = MediaQuery.paddingOf(context).top;
    // Giro 20 (S13): on the computer the trip settings are in the side bar.
    final desktop =
        amaterasuPuntiMinoriEnabled &&
        AmaterasuLayout.formatOf(MediaQuery.sizeOf(context).width) ==
            AmaterasuFormat.desktop;

    return SizedBox(
      // Quinto giro, scelta 2: compact cover, the tiles show sooner.
      height: amaterasuCopertinaCompattaEnabled ? 240 : 410,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (hasCover)
            Image.network(
              coverUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const _TripCoverFallback();
              },
            )
          else
            const _TripCoverFallback(),

          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.0, 0.32, 0.68, 1.0],
                colors: [
                  AmaterasuLegacyVeils.c66000000,
                  AmaterasuLegacyVeils.c22000000,
                  AmaterasuLegacyVeils.c99100C0A,
                  AmaterasuColors.surfaceDeep,
                ],
              ),
            ),
          ),

          Positioned(
            top: topSafePadding + 12,
            left: 16,
            child: _HeroButton(
              icon: Icons.arrow_back_rounded,
              onPressed: () {
                context.go('/trips');
              },
            ),
          ),

          // Solo Impostazioni.
          // Il menu "..." viene rimosso finché non avrà azioni reali.
          if (!desktop)
            Positioned(
              top: topSafePadding + 12,
              right: 16,
              child: _HeroButton(
                icon: (amaterasuRoundedIconsEnabled
                    ? Icons.settings_rounded
                    : Icons.settings_outlined),
                onPressed: onSettingsPressed,
              ),
            ),

          // Settimo giro, blocco C: the 16 px edge of the cards below.
          Positioned(
            left: AmaterasuSpacing.pageEdge,
            right: AmaterasuSpacing.pageEdge,
            bottom: amaterasuCopertinaCompattaEnabled ? 16 : 26,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TripStatusChip(trip: trip),
                const SizedBox(height: AmaterasuSpacing.sm2),
                Text(
                  trip.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: _titleColor,
                    fontFamily: AmaterasuFonts.cover,
                    fontSize: amaterasuCopertinaCompattaEnabled
                        ? AmaterasuTextSize.legacy30
                        : AmaterasuTextSize.legacy38,
                    height: 1.02,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.8,
                    shadows: [
                      Shadow(
                        color: AmaterasuLegacyVeils.cAA000000,
                        blurRadius: 14,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AmaterasuSpacing.legacy10),
                Row(
                  children: [
                    const Icon(
                      (amaterasuRoundedIconsEnabled
                          ? Icons.location_on_rounded
                          : Icons.location_on_outlined),
                      color: _accentColor,
                      size: 18,
                    ),
                    const SizedBox(width: AmaterasuSpacing.legacy5),
                    Expanded(
                      child: Text(
                        // Giro 20 (punto 10): all the cities of the trip.
                        amaterasuCittaViaggioEnabled
                            ? tripPlacesLine(trip)
                            : trip.destination,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _secondaryTextColor,
                          fontSize: AmaterasuTextSize.body,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AmaterasuSpacing.legacy7),
                Row(
                  children: [
                    const Icon(
                      (amaterasuRoundedIconsEnabled
                          ? Icons.calendar_month_rounded
                          : Icons.calendar_month_outlined),
                      color: _accentColor,
                      size: 18,
                    ),
                    const SizedBox(width: AmaterasuSpacing.legacy5),
                    Expanded(
                      child: Text(
                        amaterasuCopertinaCompattaEnabled
                            ? amaterasuFormatPeriodo(
                                trip.startDate,
                                trip.endDate,
                                Localizations.localeOf(context).languageCode,
                              )
                            : _formatDateRange(trip.startDate, trip.endDate),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _secondaryTextColor,
                          fontSize: AmaterasuTextSize.body,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                if (amaterasuPhasesV2Enabled)
                  TripHomeTravellersLine(tripId: trip.id),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static String _formatDateRange(DateTime startDate, DateTime endDate) {
    return '${_formatDate(startDate)} — ${_formatDate(endDate)}';
  }

  static String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');

    return '$day/$month/${date.year}';
  }
}
