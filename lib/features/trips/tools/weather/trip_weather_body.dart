// Corpo della pagina Meteo: luogo, ora dell'aggiornamento, "Apri su 3B
// Meteo", giorni della previsione (si sceglie un giorno), ore, cosa
// mettere, aria e pollini del giorno scelto, clima tipico e fonte.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/links/amaterasu_link_chip.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_block.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_info_panel.dart';
import 'trip_weather_data.dart';
import 'trip_weather_info_blocks.dart';
import 'trip_weather_labels.dart';
import 'trip_weather_tiles.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class TripWeatherBody extends StatefulWidget {
  const TripWeatherBody({super.key, required this.weather});

  final TripWeather weather;

  @override
  State<TripWeatherBody> createState() => _TripWeatherBodyState();
}

class _TripWeatherBodyState extends State<TripWeatherBody> {
  String? _selected;

  TripWeather get _w => widget.weather;

  /// First trip day inside the forecast, otherwise the first day.
  String? get _defaultDay {
    for (final d in _w.days) {
      if (_w.inTrip(d.date)) return d.date;
    }
    return _w.days.isEmpty ? null : _w.days.first.date;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final selected = _selected ?? _defaultDay;
    final day = _w.days.where((d) => d.date == selected).firstOrNull;
    final tripInForecast = _w.days.any((d) => _w.inTrip(d.date));
    const muted = TextStyle(
      color: AmaterasuColors.textMuted,
      fontSize: AmaterasuTextSize.label,
    );
    final fetched = _w.fetchedAt;
    // Giro 2: on the computer the chosen day goes in the info panel.
    final panel =
        amaterasuInfoPanelV2Enabled && AmaterasuInfoLayout.shows(context);
    final details = day == null
        ? const <Widget>[]
        : [
            TripWeatherHoursBlock(day: day, hours: _w.hoursOf(day.date)),
            TripWeatherWearBlock(day: day),
            TripWeatherAirBlock(air: _w.airOf(day.date)),
          ];
    final list = ListView(
      key: const Key('weather-page'),
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.md,
        AmaterasuSpacing.xs,
        AmaterasuSpacing.md,
        AmaterasuSpacing.xl,
      ),
      children: [
        if (fetched != null)
          Text(
            l10n.weatherUpdated(
              AmaterasuDates.day(context, fetched),
              AmaterasuDates.time(
                context,
                '${fetched.hour.toString().padLeft(2, '0')}:'
                '${fetched.minute.toString().padLeft(2, '0')}',
              ),
            ),
            style: muted,
          ),
        if (_w.stale)
          Padding(
            padding: const EdgeInsets.only(top: AmaterasuSpacing.legacy6),
            child: Text(
              l10n.weatherStale,
              key: const Key('weather-stale'),
              style: const TextStyle(color: AmaterasuColors.accentGold),
            ),
          ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: AmaterasuSpacing.sm),
          child: Align(
            alignment: Alignment.centerLeft,
            child: AmaterasuLinkChip(
              key: const Key('weather-3b'),
              link: tripWeather3bLink(_w.placeName, _w.countryCode),
              label: l10n.weatherOpen3b,
            ),
          ),
        ),
        TripSectionBlock(
          title: l10n.weatherForecast,
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.calendar_view_week_rounded
              : Icons.calendar_view_week_outlined),
          children: [
            Text(
              tripInForecast || _w.tripStart == null
                  ? l10n.weatherForecastNote(_w.placeName ?? '-')
                  : l10n.weatherTripFar,
              key: const Key('weather-note'),
              style: const TextStyle(color: AmaterasuColors.textSecondary),
            ),
            const SizedBox(height: AmaterasuSpacing.sm),
            for (final d in _w.days)
              TripWeatherDayTile(
                day: d,
                inTrip: _w.inTrip(d.date),
                selected: d.date == selected,
                onTap: () => setState(() => _selected = d.date),
              ),
          ],
        ),
        if (!panel) ...details,
        TripWeatherClimateBlock(climate: _w.climate),
        const SizedBox(height: AmaterasuSpacing.sm2),
        Text(
          l10n.weatherSource,
          key: const Key('weather-source'),
          style: muted,
        ),
      ],
    );
    if (!panel) return list;
    return AmaterasuInfoLayout(
      keyPrefix: 'weather',
      list: list,
      panel: details.isEmpty
          ? null
          : Column(
              key: Key('weather-info-$selected'),
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: details,
            ),
    );
  }
}
