// Pagina "Esporta" di Altro (tappa 3): calendario .ics con la scelta di
// alloggi, trasporti, prenotazioni e ristoranti e PDF del viaggio (3c); i
// dati si leggono solo premendo i pulsanti, file e stampa dal browser
// (lib/core/files). Nessun dato salvato, nessuna API.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/files/amaterasu_files.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_block.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_header.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_export_data.dart';
import 'trip_export_expenses_block.dart';
import 'trip_export_pdf_block.dart';
import 'trip_ics_events.dart';
import 'trip_ics_writer.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';

typedef TripExportDownload =
    bool Function(String name, String mime, String text);

class TripExportPage extends ConsumerStatefulWidget {
  const TripExportPage({
    super.key,
    required this.tripId,
    this.download = amaterasuDownloadText,
    this.offsetOf,
    this.print = amaterasuPrintHtml,
  });

  final String tripId;
  final TripExportDownload download;

  /// Replaces the browser time zones in tests.
  final TripIcsOffsetOf? offsetOf;

  /// Opens the PDF page; replaced in tests.
  final bool Function(String html) print;

  @override
  ConsumerState<TripExportPage> createState() => _TripExportPageState();
}

class _TripExportPageState extends ConsumerState<TripExportPage> {
  final _chosen = {...TripIcsCategory.values};
  bool _busy = false;

  String _label(AppLocalizations l10n, TripIcsCategory c) => switch (c) {
    TripIcsCategory.stays => l10n.tripMoreHotels,
    TripIcsCategory.transports => l10n.tripMoreTransport,
    TripIcsCategory.reservations => l10n.tripMoreBookings,
    TripIcsCategory.restaurants => l10n.tripMoreRestaurants,
  };

  Future<void> _downloadIcs() async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final name =
        ref.read(tripProvider(widget.tripId)).asData?.value?.name ?? 'Viaggio';
    setState(() => _busy = true);
    try {
      final data = await ref.read(tripExportLoaderProvider)(widget.tripId);
      final build = TripIcsEvents(l10n, offsetOf: widget.offsetOf);
      final events = [
        if (_chosen.contains(TripIcsCategory.stays)) ...build.stays(data.stays),
        if (_chosen.contains(TripIcsCategory.transports))
          ...build.transports(data.transports),
        if (_chosen.contains(TripIcsCategory.reservations))
          ...build.reservations(data.reservations),
        if (_chosen.contains(TripIcsCategory.restaurants))
          ...build.restaurants(data.restaurants),
      ];
      if (events.isEmpty) {
        showAmaterasuMessageOn(messenger, l10n.exportIcsEmpty);
        return;
      }
      final text = TripIcsWriter.write(
        name: name,
        events: events,
        now: DateTime.now(),
      );
      final slug = name
          .toLowerCase()
          .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
          .replaceAll(RegExp(r'^-+|-+$'), '');
      final file = 'amaterasu-${slug.isEmpty ? 'viaggio' : slug}.ics';
      final ok = widget.download(file, 'text/calendar;charset=utf-8', text);
      showAmaterasuMessageOn(
        messenger,
        ok ? l10n.exportIcsDone(events.length) : l10n.exportIcsFailed,
      );
    } catch (_) {
      showAmaterasuMessageOn(messenger, l10n.exportIcsFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: AmaterasuColors.surfaceDeep,
      body: SafeArea(
        child: Column(
          children: [
            TripSectionHeader(tripId: widget.tripId, title: l10n.exportTitle),
            Expanded(
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AmaterasuLayout.listMaxWidth,
                  ),
                  child: ListView(
                    key: const Key('export-page'),
                    padding: const EdgeInsets.fromLTRB(
                      AmaterasuSpacing.md,
                      AmaterasuSpacing.xs,
                      AmaterasuSpacing.md,
                      AmaterasuSpacing.xl,
                    ),
                    children: [
                      TripSectionBlock(
                        title: l10n.exportIcs,
                        icon: (amaterasuRoundedIconsEnabled
                            ? Icons.event_rounded
                            : Icons.event_outlined),
                        children: [
                          Text(
                            l10n.exportIcsBody,
                            style: const TextStyle(
                              color: AmaterasuColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: AmaterasuSpacing.sm2),
                          Text(
                            l10n.exportIcsPick,
                            style: const TextStyle(
                              color: AmaterasuColors.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: AmaterasuSpacing.legacy6),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: [
                              for (final c in TripIcsCategory.values)
                                FilterChip(
                                  key: Key('export-ics-${c.name}'),
                                  label: Text(_label(l10n, c)),
                                  selected: _chosen.contains(c),
                                  selectedColor: AmaterasuColors.accentBudget
                                      .withValues(alpha: 0.25),
                                  onSelected: (on) => setState(
                                    () =>
                                        on ? _chosen.add(c) : _chosen.remove(c),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: AmaterasuSpacing.md),
                          AmaterasuButton.large(
                            key: const Key('export-ics-download'),
                            label: l10n.exportIcsDownload,
                            leading: const Icon(Icons.download_rounded),
                            loading: _busy,
                            onPressed: _chosen.isEmpty || _busy
                                ? null
                                : _downloadIcs,
                          ),
                        ],
                      ),
                      TripExportPdfBlock(
                        tripId: widget.tripId,
                        print: widget.print,
                      ),
                      if (amaterasuSpeseV2Enabled)
                        TripExportExpensesBlock(tripId: widget.tripId),
                    ],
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
