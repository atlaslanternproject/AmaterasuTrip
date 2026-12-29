// Risultati della pagina "Cerca": filtro per sezione (chip comuni delle
// sezioni), numero di risultati e righe trovate, a pagine da 20; stati di
// caricamento ed errore con "Riprova".

import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_chips.dart';
import 'trip_search_filter.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'trip_search_parts.dart';
import 'trip_search_sources.dart';
import 'trip_search_text.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class TripSearchResults extends ConsumerStatefulWidget {
  const TripSearchResults({
    super.key,
    required this.tripId,
    required this.query,
    required this.onOpen,
  });

  final String tripId;
  final String query;
  final ValueChanged<TripSearchDoc> onOpen;

  @override
  ConsumerState<TripSearchResults> createState() => _TripSearchResultsState();
}

class _TripSearchResultsState extends ConsumerState<TripSearchResults> {
  static const _page = 20;
  TripSearchSection? _section;
  int _shown = _page;

  @override
  void didUpdateWidget(TripSearchResults old) {
    super.didUpdateWidget(old);
    if (old.query != widget.query) _shown = _page;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final docs = ref.watch(tripSearchDocsProvider(widget.tripId));
    return docs.when(
      loading: () => const Center(child: AmaterasuLoader()),
      error: (_, _) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.searchError,
              style: const TextStyle(color: AmaterasuColors.textSecondary),
            ),
            AmaterasuButton.tertiary(
              key: const Key('search-retry'),
              onPressed: () =>
                  ref.invalidate(tripSearchDocsProvider(widget.tripId)),
              label: l10n.searchRetry,
            ),
          ],
        ),
      ),
      data: (all) {
        final found = <(TripSearchDoc, String)>[
          for (final d in all)
            if (tripSearchMatch([d.title, ...d.texts], widget.query)
                case final snippet?)
              (d, snippet),
        ];
        final counts = <TripSearchSection, int>{};
        for (final (d, _) in found) {
          counts[d.section] = (counts[d.section] ?? 0) + 1;
        }
        final section = counts.containsKey(_section) ? _section : null;
        final shown = [
          for (final r in found)
            if (section == null || r.$1.section == section) r,
        ];
        // Blocco F (tavola Ricerca): risultati raggruppati per sezione.
        if (amaterasuToolsV2Enabled) tripSearchByGroup(shown);
        return ListView(
          key: const Key('search-results'),
          padding: const EdgeInsets.fromLTRB(
            AmaterasuSpacing.md,
            AmaterasuSpacing.xs,
            AmaterasuSpacing.md,
            AmaterasuSpacing.xl,
          ),
          children: [
            // Giro 20 (S94): the common Filtri pill, not a row of chips.
            if (counts.length > 1 && amaterasuPuntiMinoriEnabled) ...[
              Align(
                alignment: Alignment.centerLeft,
                child: TripSearchFilter(
                  counts: counts,
                  selected: section,
                  onChanged: (s) => setState(() {
                    _section = s;
                    _shown = _page;
                  }),
                ),
              ),
              const SizedBox(height: AmaterasuSpacing.sm),
            ] else if (counts.length > 1) ...[
              TripSectionChoices<TripSearchSection>(
                keyPrefix: 'search-section',
                values: [
                  for (final s in TripSearchSection.values)
                    if (counts.containsKey(s)) s,
                ],
                codeOf: (s) => s.name,
                labelOf: (s) =>
                    l10n.searchSectionCount(s.label(l10n), counts[s]!),
                iconOf: (s) => s.icon,
                selected: section,
                allowNone: true,
                onChanged: (s) => setState(() {
                  _section = s;
                  _shown = _page;
                }),
              ),
              const SizedBox(height: AmaterasuSpacing.sm),
            ],
            if (amaterasuMascotEnabled && shown.isEmpty)
              const Center(
                child: AmaterasuMascot(
                  key: Key('search-empty-hikari'),
                  mood: HikariMoods.emptySearch,
                ),
              ),
            Text(
              shown.isEmpty
                  ? l10n.searchEmpty(widget.query)
                  : l10n.searchCount(shown.length),
              key: const Key('search-count'),
              style: const TextStyle(color: AmaterasuColors.textMuted),
            ),
            const SizedBox(height: AmaterasuSpacing.sm),
            for (final (n, (d, snippet)) in shown.take(_shown).indexed) ...[
              if (amaterasuToolsV2Enabled &&
                  (n == 0 || shown[n - 1].$1.section != d.section))
                Padding(
                  key: Key('search-group-${d.section.name}'),
                  padding: const EdgeInsets.only(
                    top: AmaterasuSpacing.sm,
                    bottom: AmaterasuSpacing.xs,
                  ),
                  child: Text(
                    d.section.label(l10n),
                    style: const TextStyle(
                      color: AmaterasuColors.accentGold,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              TripSearchResultTile(
                doc: d,
                snippet: snippet,
                onTap: () => widget.onOpen(d),
              ),
            ],
            if (shown.length > _shown)
              AmaterasuButton.tertiary(
                key: const Key('search-more'),
                onPressed: () => setState(() => _shown += _page),
                label: l10n.searchMore,
              ),
          ],
        );
      },
    );
  }
}

/// Blocco F: i risultati in ordine di sezione (stabile dentro la sezione).
void tripSearchByGroup(List<(TripSearchDoc, String)> results) {
  final order = {for (final (n, r) in results.indexed) r: n};
  results.sort((a, b) {
    final s = a.$1.section.index.compareTo(b.$1.section.index);
    return s != 0 ? s : order[a]!.compareTo(order[b]!);
  });
}
