// Riquadri Meteo e Spese della Home del viaggio (1.99.0, HOME-VIAGGIO
// passo 4), nelle fasi Prima e Durante. Meteo: la stessa richiesta della
// pagina Meteo (una per sessione, cache condivisa sul server), giorno di
// oggi o della partenza. Spese: totali del modulo condiviso del budget come
// nelle Statistiche (stessa valuta, stessi tassi), finora e di oggi.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/features/trips/tools/stats/trip_stats_data.dart';
import 'package:amaterasutrip/features/trips/tools/weather/trip_weather_labels.dart';
import 'package:amaterasutrip/features/trips/tools/weather/trip_weather_provider.dart';
import 'package:amaterasutrip/features/trips/tools/weather/trip_weather_rules.dart';
import 'package:amaterasutrip/features/trips/tools/weather/trip_weather_tiles.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_home_tile.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

/// Shared expenses read once when the home opens.
final tripHomeExpensesProvider = FutureProvider.autoDispose
    .family<TripStatsExpenses?, String>(
      (ref, tripId) => ref.watch(tripStatsExpensesLoaderProvider)(tripId),
    );

String _ymd(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';

class TripHomeMoneyTiles extends ConsumerWidget {
  const TripHomeMoneyTiles({
    super.key,
    required this.tripId,
    required this.day,
    required this.during,
  });

  final String tripId;

  /// Day of the forecast: today (during) or the first day (before).
  final DateTime day;
  final bool during;

  static const _text = TextStyle(color: AmaterasuColors.textPrimary);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final weather = ref.watch(tripWeatherProvider(tripId)).asData?.value;
    final forecast = weather?.days
        .where((d) => d.date == _ymd(day))
        .firstOrNull;
    final e = ref.watch(tripHomeExpensesProvider(tripId)).asData?.value;
    final today = DateTime(day.year, day.month, day.day);
    void open(String page) => context.go('/trips/$tripId/more/$page');
    return Column(
      children: [
        if (forecast != null)
          TripHomeTile(
            key: const Key('trip-home-weather'),
            icon: (amaterasuRoundedIconsEnabled
                ? Icons.wb_sunny_rounded
                : Icons.wb_sunny_outlined),
            title: during
                ? l10n.tripHomeWeatherToday
                : l10n.tripHomeWeatherStart(
                    tripWeatherDayLabel(context, forecast.date),
                  ),
            onTap: () => open('weather'),
            children: [
              Row(
                children: [
                  Icon(
                    tripWeatherSkyIcon(tripWeatherSkyOf(forecast.code)),
                    color: AmaterasuColors.accentGold,
                  ),
                  const SizedBox(width: AmaterasuSpacing.sm),
                  Expanded(
                    child: Text(
                      '${tripWeatherSkyLabel(l10n, tripWeatherSkyOf(forecast.code))}'
                      ' · ${tripWeatherDeg(forecast.max)} / '
                      '${tripWeatherDeg(forecast.min)}',
                      style: _text,
                    ),
                  ),
                ],
              ),
            ],
          ),
        if (e != null)
          TripHomeTile(
            key: const Key('trip-home-spent'),
            icon: (amaterasuRoundedIconsEnabled
                ? Icons.account_balance_wallet_rounded
                : Icons.account_balance_wallet_outlined),
            title: l10n.tripHomeSpentTitle,
            onTap: () => open('expenses'),
            children: [
              Text(
                l10n.tripHomeSpentSoFar(
                  BudgetMoneyFormatter.format(e.totals.total, e.currency),
                ),
                key: const Key('trip-home-spent-total'),
                style: _text,
              ),
              if (during)
                Text(
                  l10n.tripHomeSpentToday(
                    BudgetMoneyFormatter.format(
                      e.totals.daily[today] ?? 0,
                      e.currency,
                    ),
                  ),
                  key: const Key('trip-home-spent-today'),
                  style: _text,
                ),
            ],
          ),
      ],
    );
  }
}
