// Meteo: il blocco delle ore di un giorno, sotto la sua card
// (parte di trip_weather_tiles.dart).

part of 'trip_weather_tiles.dart';

class TripWeatherHoursBlock extends StatelessWidget {
  const TripWeatherHoursBlock({
    super.key,
    required this.day,
    required this.hours,
  });

  final TripWeatherDay day;
  final List<TripWeatherHour> hours;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    const small = TextStyle(
      color: AmaterasuColors.textSecondary,
      fontSize: AmaterasuTextSize.label,
    );
    return TripSectionBlock(
      title: l10n.weatherHours(tripWeatherDayLabel(context, day.date)),
      icon: (amaterasuRoundedIconsEnabled
          ? Icons.schedule_rounded
          : Icons.schedule_outlined),
      children: [
        Text(
          l10n.weatherSun(
            _clock(context, day.sunrise),
            _clock(context, day.sunset),
          ),
          key: const Key('weather-sun'),
          style: const TextStyle(color: AmaterasuColors.textPrimary),
        ),
        Text(l10n.weatherWindUv(_n(day.wind), _n(day.uv)), style: small),
        const SizedBox(height: AmaterasuSpacing.sm),
        KeyedSubtree(
          key: const Key('weather-hours'),
          child: AmaterasuHorizontalStrip(
            keyPrefix: 'weather-hours',
            height: MediaQuery.textScalerOf(context).scale(96),
            previousLabel: AppLocalizations.of(context)!.stripPrevious,
            nextLabel: AppLocalizations.of(context)!.stripNext,
            children: [
              for (final h in hours)
                Container(
                  width: 64,
                  margin: const EdgeInsets.only(
                    right: AmaterasuSpacing.legacy6,
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: AmaterasuSpacing.legacy6,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: AmaterasuColors.borderWarm),
                    borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(_clock(context, h.time), style: small),
                      Icon(
                        tripWeatherSkyIcon(tripWeatherSkyOf(h.code)),
                        size: 18,
                        color: AmaterasuColors.accentGold,
                      ),
                      Text(
                        tripWeatherDeg(h.temp),
                        style: const TextStyle(
                          color: AmaterasuColors.textPrimary,
                        ),
                      ),
                      Text(
                        h.rain == null ? '' : '${_n(h.rain)}%',
                        style: small,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
