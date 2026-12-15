// Pagina "Statistiche" di Altro (tappa 3b): tre numeri (notti, città,
// spese condivise), ciambella e spese per persona dal modulo del budget,
// paesi e città, trasporti per tipo, ristoranti provati e luoghi
// visitati. Solo lettura, dati letti all'apertura della pagina.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/transport/widgets/trip_transport_labels.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_block.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_header.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'trip_stats.dart';
import 'trip_stats_data.dart';
import 'trip_stats_expenses.dart';
import 'trip_stats_planned_block.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';

const _text = TextStyle(color: AmaterasuColors.textPrimary);
const _muted = TextStyle(
  color: AmaterasuColors.textMuted,
  fontSize: AmaterasuTextSize.label,
);

class TripStatsPage extends ConsumerWidget {
  const TripStatsPage({super.key, required this.tripId});

  final String tripId;

  Widget _number(String key, String value, String label) => Container(
    key: Key('stats-$key'),
    width: 150,
    padding: const EdgeInsets.all(AmaterasuSpacing.legacy14),
    decoration: BoxDecoration(
      color: AmaterasuColors.surfaceRaised,
      borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
      border: Border.all(color: AmaterasuColors.borderWarm),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            color: AmaterasuColors.accentGold,
            fontSize: AmaterasuTextSize.number,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(label, style: _muted),
      ],
    ),
  );

  Widget _body(BuildContext context, TripStatsData data) {
    final l10n = AppLocalizations.of(context)!;
    final s = TripStats.from(data);
    final e = data.expenses;
    String list(Set<String> values) =>
        values.isEmpty ? l10n.statsNone : (values.toList()..sort()).join(', ');
    return ListView(
      key: const Key('stats-page'),
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.md,
        AmaterasuSpacing.xs,
        AmaterasuSpacing.md,
        AmaterasuSpacing.xl,
      ),
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _number('nights', '${s.nights}', l10n.statsNights),
            _number('cities', '${s.cities.length}', l10n.statsCities),
            _number(
              'spent',
              e == null
                  ? '—'
                  : BudgetMoneyFormatter.format(e.totals.total, e.currency),
              l10n.statsSpent,
            ),
          ],
        ),
        const SizedBox(height: AmaterasuSpacing.sm2),
        TripStatsExpenseBlocks(expenses: e),
        TripStatsPlannedBlock(data: data),
        TripSectionBlock(
          title: l10n.statsPlaces,
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.public_rounded
              : Icons.public_outlined),
          children: [
            Text(
              list(s.countries),
              key: const Key('stats-countries'),
              style: _text,
            ),
            Text(
              list(s.cities),
              key: const Key('stats-city-list'),
              style: _text,
            ),
            Text(l10n.statsPlacesNote, style: _muted),
          ],
        ),
        TripSectionBlock(
          title: l10n.statsTransports,
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.train_rounded
              : Icons.train_outlined),
          children: [
            if (s.transportsByType.isEmpty) Text(l10n.statsNone, style: _text),
            for (final t in s.transportsByType.entries)
              Row(
                key: Key('stats-transport-${t.key.code}'),
                children: [
                  Icon(
                    TripTransportLabels.icon(t.key),
                    size: 18,
                    color: AmaterasuColors.accentGold,
                  ),
                  const SizedBox(width: AmaterasuSpacing.sm),
                  Expanded(
                    child: Text(
                      TripTransportLabels.type(t.key, l10n),
                      style: _text,
                    ),
                  ),
                  Text('${t.value}', style: _text),
                ],
              ),
          ],
        ),
        TripSectionBlock(
          title: l10n.statsFoodAndPlaces,
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.restaurant_rounded
              : Icons.restaurant_outlined),
          children: [
            Text(l10n.statsTried(s.tried, s.restaurants), style: _text),
            if (s.averageRating != null)
              Text(
                l10n.statsRating(s.averageRating!.toStringAsFixed(1)),
                style: _text,
              ),
            Text(l10n.statsVisited(s.visited, s.places), style: _text),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final stats = ref.watch(tripStatsProvider(tripId));
    return Scaffold(
      backgroundColor: AmaterasuColors.surfaceDeep,
      body: SafeArea(
        child: Column(
          children: [
            TripSectionHeader(tripId: tripId, title: l10n.statsTitle),
            Expanded(
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AmaterasuLayout.listMaxWidth,
                  ),
                  child: stats.when(
                    data: (data) => _body(context, data),
                    loading: () => const Center(child: AmaterasuLoader()),
                    error: (_, _) => Center(
                      child: AmaterasuButton.tertiary(
                        key: const Key('stats-retry'),
                        onPressed: () =>
                            ref.invalidate(tripStatsProvider(tripId)),
                        label: '${l10n.statsError} ${l10n.statsRetry}',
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
