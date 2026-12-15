// Pagina "Aggiungi al calendario" di Strumenti (decisione 16, tavola
// AggiungiCalendario): quanti eventi per categoria, interruttore per
// ognuna e download del file .ics con lo stesso codice di Esporta. Nessun
// link condiviso: il file non si aggiorna da solo e la pagina lo dice.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/files/amaterasu_files.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_header.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_export_data.dart';
import 'trip_export_page.dart';
import 'trip_ics_build.dart';
import 'trip_ics_events.dart';
import 'trip_ics_writer.dart';

/// The sections of the trip, read once when the page opens.
final tripCalendarDataProvider = FutureProvider.autoDispose
    .family<TripExportData, String>(
      (ref, tripId) => ref.read(tripExportLoaderProvider)(tripId),
    );

class TripCalendarPage extends ConsumerStatefulWidget {
  const TripCalendarPage({
    super.key,
    required this.tripId,
    this.download = amaterasuDownloadText,
  });

  final String tripId;
  final TripExportDownload download;

  @override
  ConsumerState<TripCalendarPage> createState() => _TripCalendarPageState();
}

class _TripCalendarPageState extends ConsumerState<TripCalendarPage> {
  final _chosen = {...TripIcsCategory.values};

  String _label(AppLocalizations l10n, TripIcsCategory c) => switch (c) {
    TripIcsCategory.stays => l10n.calendarCheckInOut,
    TripIcsCategory.transports => l10n.tripMoreTransport,
    TripIcsCategory.reservations => l10n.tripMoreBookings,
    TripIcsCategory.restaurants => l10n.tripMoreRestaurants,
  };

  void _download(TripExportData data) {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final name =
        ref.read(tripProvider(widget.tripId)).asData?.value?.name ?? 'Viaggio';
    final events = tripIcsEventsOf(TripIcsEvents(l10n), data, _chosen);
    if (events.isEmpty) {
      return showAmaterasuMessageOn(messenger, l10n.exportIcsEmpty);
    }
    final text = TripIcsWriter.write(
      name: name,
      events: events,
      now: DateTime.now(),
    );
    final ok = widget.download(
      tripIcsFileName(name),
      'text/calendar;charset=utf-8',
      text,
    );
    showAmaterasuMessageOn(
      messenger,
      ok ? l10n.exportIcsDone(events.length) : l10n.exportIcsFailed,
    );
  }

  Widget _body(TripExportData data) {
    final l10n = AppLocalizations.of(context)!;
    const muted = TextStyle(color: AmaterasuColors.textSecondary);
    final build = TripIcsEvents(l10n);
    return ListView(
      key: const Key('calendar-page'),
      padding: const EdgeInsets.all(AmaterasuSpacing.md),
      children: [
        Text(l10n.calendarIntro, style: muted),
        const SizedBox(height: AmaterasuSpacing.sm2),
        for (final c in TripIcsCategory.values)
          SwitchListTile(
            key: Key('calendar-${c.name}'),
            contentPadding: EdgeInsets.zero,
            title: Text(
              _label(l10n, c),
              style: const TextStyle(color: AmaterasuColors.textPrimary),
            ),
            subtitle: Text(
              l10n.calendarEvents(tripIcsEventsOf(build, data, {c}).length),
              style: muted,
            ),
            value: _chosen.contains(c),
            onChanged: (on) =>
                setState(() => on ? _chosen.add(c) : _chosen.remove(c)),
          ),
        const SizedBox(height: AmaterasuSpacing.md),
        AmaterasuButton.large(
          key: const Key('calendar-download'),
          label: l10n.calendarDownload,
          leading: const Icon(Icons.download_rounded),
          onPressed: _chosen.isEmpty ? null : () => _download(data),
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        Text(l10n.calendarOnlyYou, style: muted),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final data = ref.watch(tripCalendarDataProvider(widget.tripId));
    return Scaffold(
      backgroundColor: AmaterasuColors.surfaceDeep,
      body: SafeArea(
        child: Column(
          children: [
            TripSectionHeader(
              tripId: widget.tripId,
              title: l10n.tripMoreCalendar,
            ),
            Expanded(
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AmaterasuLayout.listMaxWidth,
                  ),
                  child: data.when(
                    data: _body,
                    loading: () => const Center(child: AmaterasuLoader()),
                    error: (_, _) => Center(
                      child: AmaterasuButton.tertiary(
                        key: const Key('calendar-retry'),
                        label: l10n.exportIcsFailed,
                        onPressed: () => ref.invalidate(
                          tripCalendarDataProvider(widget.tripId),
                        ),
                      ),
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
