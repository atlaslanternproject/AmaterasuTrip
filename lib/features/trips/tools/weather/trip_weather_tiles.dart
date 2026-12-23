// Righe del Meteo: un giorno della previsione (cielo, massima e minima,
// pioggia, scritta "Viaggio"; si tocca per sceglierlo) e il blocco "Ora per
// ora" del giorno scelto, con alba, tramonto, vento e raggi UV.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_horizontal_strip.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_block.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_weather_data.dart';
import 'trip_weather_labels.dart';
import 'trip_weather_rules.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

part 'trip_weather_hours.dart';

String tripWeatherDeg(double? v) => v == null ? '-' : '${v.round()}°';
String _n(double? v) => v == null ? '-' : '${v.round()}';
String _clock(BuildContext context, String? iso) =>
    iso == null || iso.length < 16
    ? '-'
    : AmaterasuDates.time(context, iso.substring(11, 16));
DateTime? _date(String ymd) => DateTime.tryParse(ymd);

String tripWeatherDayLabel(BuildContext context, String ymd) {
  final d = _date(ymd);
  return d == null ? ymd : AmaterasuDates.day(context, d);
}

class TripWeatherDayTile extends StatelessWidget {
  const TripWeatherDayTile({
    super.key,
    required this.day,
    required this.inTrip,
    required this.selected,
    required this.onTap,
  });

  final TripWeatherDay day;
  final bool inTrip;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final sky = tripWeatherSkyOf(day.code);
    return Padding(
      padding: const EdgeInsets.only(bottom: AmaterasuSpacing.legacy6),
      child: Material(
        color: selected ? AmaterasuColors.surfaceRaised : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
          side: BorderSide(
            color: selected
                ? AmaterasuColors.primary
                : AmaterasuColors.borderWarm,
          ),
        ),
        child: InkWell(
          key: Key('weather-day-${day.date}'),
          borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AmaterasuSpacing.sm2,
              vertical: AmaterasuSpacing.sm,
            ),
            child: Row(
              children: [
                Icon(
                  tripWeatherSkyIcon(sky),
                  color: AmaterasuColors.accentGold,
                ),
                const SizedBox(width: AmaterasuSpacing.legacy10),
                Expanded(
                  child: Wrap(
                    spacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        tripWeatherDayLabel(context, day.date),
                        style: const TextStyle(
                          color: AmaterasuColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        tripWeatherSkyLabel(l10n, sky),
                        style: const TextStyle(
                          color: AmaterasuColors.textSecondary,
                          fontSize: AmaterasuTextSize.bodySmall,
                        ),
                      ),
                      if (inTrip)
                        Text(
                          l10n.weatherTripDay,
                          key: Key('weather-trip-${day.date}'),
                          style: const TextStyle(
                            color: AmaterasuColors.primary,
                            fontSize: AmaterasuTextSize.label,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${tripWeatherDeg(day.max)} / ${tripWeatherDeg(day.min)}',
                      style: const TextStyle(
                        color: AmaterasuColors.textPrimary,
                      ),
                    ),
                    if (day.rain != null)
                      Text(
                        l10n.weatherRainChance(_n(day.rain)),
                        style: const TextStyle(
                          color: AmaterasuColors.textMuted,
                          fontSize: AmaterasuTextSize.label,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
