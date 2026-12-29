// Pagina "Altro" del workspace: accesso alle sezioni secondarie del viaggio,
// con la barra "Cerca" in alto (ricerca in tutte le sezioni, stessa pagina
// di prima).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_page_header.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';

import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_more_card.dart';
import 'trip_more_grid.dart';
import 'trip_more_items.dart';
import 'trip_more_tiles.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';

class TripMorePage extends StatelessWidget {
  const TripMorePage({super.key, required this.tripId});

  final String tripId;

  static const Color _backgroundColor = AmaterasuColors.page;
  static const Color _surfaceColor = AmaterasuColors.surfaceWarm;
  static const Color _borderColor = AmaterasuColors.borderAccent;
  static const Color _accentColor = AmaterasuColors.accentBudget;
  static const Color _titleColor = AmaterasuColors.textPrimary;
  static const Color _secondaryTextColor = AmaterasuColors.textSecondary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final items = tripMoreItems(l10n, tripId);

    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            if (amaterasuMarginiEnabled)
              AmaterasuPageHeader(
                title: l10n.tripMoreTitle,
                // Giro 20 (S89): Altro is a page of the bar, no arrow.
                onBack: amaterasuPuntiMinoriEnabled
                    ? null
                    : () => context.go('/trips/$tripId'),
                subtitle: Consumer(
                  builder: (context, ref, _) => Text(
                    amaterasuAncoraDaFareEnabled
                        ? ref.watch(tripProvider(tripId)).value?.name ??
                              l10n.tripMoreSubtitle
                        : l10n.tripMoreSubtitle,
                    key: const Key('more-subtitle'),
                    style: const TextStyle(
                      color: _secondaryTextColor,
                      fontSize: AmaterasuTextSize.bodySmall,
                    ),
                  ),
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AmaterasuSpacing.sm2,
                  AmaterasuSpacing.sm2,
                  AmaterasuSpacing.legacy20,
                  AmaterasuSpacing.sm2,
                ),
                child: Row(
                  children: [
                    // Giro 20 (S89): Altro is a page of the bar, no arrow.
                    if (!amaterasuPuntiMinoriEnabled)
                      IconButton(
                        tooltip: MaterialLocalizations.of(
                          context,
                        ).backButtonTooltip,
                        onPressed: () => context.go('/trips/$tripId'),
                        icon: const Icon(
                          Icons.arrow_back_rounded,
                          color: _titleColor,
                        ),
                      ),
                    const SizedBox(width: AmaterasuSpacing.xs),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.tripMoreTitle,
                            style: const TextStyle(
                              color: _titleColor,
                              fontSize: AmaterasuTextSize.display,
                              fontFamily: AmaterasuFonts.title,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: AmaterasuSpacing.legacy2),
                          // Sesto giro, blocco F: il nome del viaggio, come
                          // la tavola Altro.
                          Consumer(
                            builder: (context, ref, _) => Text(
                              amaterasuAncoraDaFareEnabled
                                  ? ref
                                            .watch(tripProvider(tripId))
                                            .value
                                            ?.name ??
                                        l10n.tripMoreSubtitle
                                  : l10n.tripMoreSubtitle,
                              key: const Key('more-subtitle'),
                              style: const TextStyle(
                                color: _secondaryTextColor,
                                fontSize: AmaterasuTextSize.bodySmall,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AmaterasuSpacing.pageEdge,
                0,
                AmaterasuSpacing.pageEdge,
                AmaterasuSpacing.xs,
              ),
              child: Material(
                color: _surfaceColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AmaterasuRadius.md),
                  side: const BorderSide(color: _borderColor),
                ),
                child: InkWell(
                  key: const Key('more-search'),
                  borderRadius: BorderRadius.circular(AmaterasuRadius.md),
                  onTap: () => context.go('/trips/$tripId/more/search'),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AmaterasuSpacing.md,
                      vertical: AmaterasuSpacing.legacy14,
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.search_rounded, color: _accentColor),
                        const SizedBox(width: AmaterasuSpacing.sm2),
                        Expanded(
                          child: Text(
                            l10n.tripMoreSearchSubtitle,
                            style: const TextStyle(
                              color: _secondaryTextColor,
                              fontSize: AmaterasuTextSize.body,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              // Step 6h: three groups in a two-column grid (behind a switch).
              // Quinto giro, scelta 3: tiles grid first.
              child: amaterasuAltroGrigliaEnabled
                  ? TripMoreTiles(tripId: tripId)
                  : amaterasuMoreGridEnabled
                  ? TripMoreGrid(tripId: tripId)
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(
                        AmaterasuSpacing.pageEdge,
                        AmaterasuSpacing.sm2,
                        AmaterasuSpacing.pageEdge,
                        AmaterasuSpacing.lg,
                      ),
                      itemCount: items.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: AmaterasuSpacing.cardGap),
                      itemBuilder: (context, index) {
                        final item = items[index];

                        return TripMoreCard(
                          item: item,
                          onTap: () => context.go(item.route),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
