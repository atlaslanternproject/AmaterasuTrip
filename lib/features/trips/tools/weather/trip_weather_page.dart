// Pagina "Meteo" di Altro (nuova tappa 1b): previsioni della destinazione
// dalla funzione getTripWeather (cache condivisa per viaggio), con stati
// di caricamento ed errore ("Riprova"). Nessun dato salvato dall'app.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_header.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/feedback/amaterasu_error_box.dart';
import 'trip_weather_body.dart';
import 'trip_weather_provider.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';

class TripWeatherPage extends ConsumerWidget {
  const TripWeatherPage({super.key, required this.tripId});

  final String tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final weather = ref.watch(tripWeatherProvider(tripId));
    // M41: which city the forecast is for (the trip destination).
    final city = amaterasuPiccoliEnabled
        ? ref.watch(tripProvider(tripId)).asData?.value?.destination.trim()
        : null;
    return Scaffold(
      backgroundColor: AmaterasuColors.page,
      body: SafeArea(
        child: Column(
          children: [
            TripSectionHeader(
              tripId: tripId,
              title: l10n.weatherTitle,
              subtitle: city == null || city.isEmpty
                  ? null
                  : Text(
                      l10n.weatherForCity(city),
                      key: const Key('weather-city'),
                      style: const TextStyle(
                        color: AmaterasuColors.textSecondary,
                      ),
                    ),
            ),
            Expanded(
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AmaterasuLayout.listMaxWidth,
                  ),
                  child: weather.when(
                    data: (w) => TripWeatherBody(weather: w),
                    loading: () => const Center(child: AmaterasuLoader()),
                    error: (error, _) => _TripWeatherError(
                      error: tripWeatherErrorOf(error),
                      onRetry: () =>
                          ref.invalidate(tripWeatherProvider(tripId)),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TripWeatherError extends StatelessWidget {
  const _TripWeatherError({required this.error, required this.onRetry});

  final TripWeatherError error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final noPlace = error == TripWeatherError.noDestination;
    // Settimo giro, blocco B: the common error box of the list pages.
    if (amaterasuPiuFiltriEnabled && !noPlace) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AmaterasuSpacing.lg),
          child: AmaterasuErrorBox(
            key: const Key('weather-error'),
            message: l10n.weatherUnavailable,
            onRetry: onRetry,
          ),
        ),
      );
    }
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AmaterasuSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              noPlace
                  ? (amaterasuRoundedIconsEnabled
                        ? Icons.location_off_rounded
                        : Icons.location_off_outlined)
                  : (amaterasuRoundedIconsEnabled
                        ? Icons.cloud_off_rounded
                        : Icons.cloud_off_outlined),
              color: AmaterasuColors.textMuted,
              size: 40,
            ),
            const SizedBox(height: AmaterasuSpacing.sm2),
            Text(
              noPlace ? l10n.weatherNoDestination : l10n.weatherUnavailable,
              key: const Key('weather-error'),
              textAlign: TextAlign.center,
              style: const TextStyle(color: AmaterasuColors.textSecondary),
            ),
            if (!noPlace) ...[
              const SizedBox(height: AmaterasuSpacing.sm2),
              AmaterasuButton.secondary(
                key: const Key('weather-retry'),
                onPressed: onRetry,
                label: l10n.weatherRetry,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
