// Riquadri della fase "Dopo" della Home del viaggio (1.100.0,
// HOME-VIAGGIO passo 5): tre numeri delle Statistiche (notti, città, spese
// condivise; stessa lettura della pagina, tocco = Statistiche) e "Ricordi"
// (diario e album, Esporta in PDF, cartella del viaggio su Drive se c'è).
// Con amaterasuPhasesV2Enabled in cima "Chiudi il viaggio" (DopoChiusura).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/tools/stats/trip_stats.dart';
import 'package:amaterasutrip/features/trips/tools/stats/trip_stats_data.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_close_steps_page.dart';
import 'trip_home_tile.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

const _hint = TextStyle(color: AmaterasuColors.textSecondary);

class TripHomeAfterTiles extends ConsumerWidget {
  const TripHomeAfterTiles({super.key, required this.trip});

  final Trip trip;

  static Widget _number(String key, String value, String label) => Padding(
    key: Key('trip-home-stat-$key'),
    padding: const EdgeInsets.only(right: AmaterasuSpacing.md),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            color: AmaterasuColors.textPrimary,
            fontSize: AmaterasuTextSize.title,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: AmaterasuColors.textSecondary),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final data = ref.watch(tripStatsProvider(trip.id)).asData?.value;
    void open(String page) => context.go('/trips/${trip.id}/more/$page');
    final folder = trip.cloudArchive?.folderUrl;
    Widget folderButton(String url) => AmaterasuButton.secondary(
      key: const Key('trip-home-open-folder'),
      icon: (amaterasuRoundedIconsEnabled
          ? Icons.folder_rounded
          : Icons.folder_outlined),
      label: l10n.exportPdfFolder,
      onPressed: () => AmaterasuLinkOpener.openWebLink(
        context,
        url,
        invalidMessage: l10n.commonLinkInvalid,
        failedMessage: l10n.commonLinkOpenFailed,
        copyLabel: l10n.commonLinkCopy,
      ),
    );
    return Column(
      children: [
        if (amaterasuPhasesV2Enabled && trip.status == TripStatus.active)
          TripHomeTile(
            key: const Key('trip-home-close'),
            icon: Icons.inventory_2_rounded,
            title: l10n.tripCloseTitle,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) =>
                    TripCloseStepsPage(trip: trip, now: DateTime.now()),
              ),
            ),
            children: [
              Text(
                l10n.tripCloseOpenHint,
                style: const TextStyle(color: AmaterasuColors.textSecondary),
              ),
            ],
          ),
        if (data != null)
          TripHomeTile(
            key: const Key('trip-home-stats'),
            icon: (amaterasuRoundedIconsEnabled
                ? Icons.insights_rounded
                : Icons.insights_outlined),
            title: l10n.statsTitle,
            onTap: () => open('stats'),
            children: [
              Builder(
                builder: (context) {
                  final s = TripStats.from(data).withTrip(trip);
                  final e = data.expenses;
                  return Wrap(
                    runSpacing: 8,
                    children: [
                      _number('nights', '${s.nights}', l10n.statsNights),
                      _number('cities', '${s.cities.length}', l10n.statsCities),
                      _number(
                        'spent',
                        e == null
                            ? '—'
                            : BudgetMoneyFormatter.format(
                                e.totals.total,
                                e.currency,
                              ),
                        l10n.statsSpent,
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        // Giro 20 (D34): the card opens Ricordi (no button with the same
        // name inside) and Esporta has its own card.
        if (amaterasuPuntiMinoriEnabled) ...[
          TripHomeTile(
            key: const Key('trip-home-memories'),
            icon: Icons.photo_album_rounded,
            title: l10n.tripMoreMemories,
            onTap: () => open('memories'),
            children: [Text(l10n.tripHomeMemoriesHint, style: _hint)],
          ),
          TripHomeTile(
            key: const Key('trip-home-export'),
            icon: Icons.picture_as_pdf_rounded,
            title: l10n.exportTitle,
            onTap: () => open('export'),
            children: [
              Text(l10n.tripHomeExportHint, style: _hint),
              if (folder != null) ...[
                const SizedBox(height: AmaterasuSpacing.sm),
                folderButton(folder),
              ],
            ],
          ),
        ] else
          TripHomeTile(
            key: const Key('trip-home-memories'),
            icon: (amaterasuRoundedIconsEnabled
                ? Icons.photo_album_rounded
                : Icons.photo_album_outlined),
            title: l10n.tripMoreMemories,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  AmaterasuButton.secondary(
                    key: const Key('trip-home-open-memories'),
                    icon: (amaterasuRoundedIconsEnabled
                        ? Icons.auto_stories_rounded
                        : Icons.auto_stories_outlined),
                    label: l10n.tripMoreMemories,
                    onPressed: () => open('memories'),
                  ),
                  AmaterasuButton.secondary(
                    key: const Key('trip-home-open-export'),
                    icon: (amaterasuRoundedIconsEnabled
                        ? Icons.picture_as_pdf_rounded
                        : Icons.picture_as_pdf_outlined),
                    label: l10n.exportTitle,
                    onPressed: () => open('export'),
                  ),
                  if (folder != null) folderButton(folder),
                ],
              ),
            ],
          ),
      ],
    );
  }
}
