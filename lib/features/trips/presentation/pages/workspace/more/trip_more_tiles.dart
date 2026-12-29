// "Altro" a griglia di riquadri (quinto giro, scelta 3,
// amaterasuAltroGrigliaEnabled): nei tre gruppi, riquadri con icona e nome
// (la descrizione resta nel suggerimento e per i lettori di schermo); 3 per
// riga sul telefono, fino a 6 sul computer. Stesse voci e stesse rotte.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/features/trips/presentation/widgets/invite/trip_join_request_badge.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_group_label.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_more_groups.dart';
import 'trip_more_items.dart';

/// Width of one tile; the columns follow the space (3 to 6).
const double _tileWidth = 130;
const double _tileHeight = 128;

class TripMoreTiles extends StatelessWidget {
  const TripMoreTiles({super.key, required this.tripId});

  final String tripId;

  @override
  Widget build(BuildContext context) {
    final groups = tripMoreGroups(
      AppLocalizations.of(context)!,
      tripId,
      desktop:
          AmaterasuLayout.formatOf(MediaQuery.sizeOf(context).width) ==
          AmaterasuFormat.desktop,
    );
    return LayoutBuilder(
      builder: (context, box) {
        final inner = box.maxWidth - 2 * AmaterasuSpacing.pageEdge;
        final columns = (inner / _tileWidth).floor().clamp(3, 6);
        return ListView(
          key: const Key('more-tiles'),
          padding: const EdgeInsets.fromLTRB(
            AmaterasuSpacing.pageEdge,
            AmaterasuSpacing.sm2,
            AmaterasuSpacing.pageEdge,
            AmaterasuSpacing.lg,
          ),
          children: [
            for (final (title, items) in groups) ...[
              if (amaterasuTitoliNomiEnabled)
                AmaterasuGroupLabel(title)
              else
                Padding(
                  padding: const EdgeInsets.only(
                    top: AmaterasuSpacing.sm2,
                    bottom: AmaterasuSpacing.sm,
                  ),
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: AmaterasuColors.accentGold,
                      fontSize: AmaterasuTextSize.section,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              if (amaterasuPuntiMinoriEnabled)
                _rows(context, items, columns)
              else
                GridView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    mainAxisSpacing: AmaterasuSpacing.sm2,
                    crossAxisSpacing: AmaterasuSpacing.sm2,
                    // Icon and two lines of name, also with larger text.
                    mainAxisExtent:
                        _tileHeight *
                        MediaQuery.textScalerOf(
                          context,
                        ).scale(1).clamp(1.0, 1.6),
                  ),
                  children: [
                    for (final item in items)
                      _Tile(item: item, onTap: () => context.go(item.route)),
                  ],
                ),
            ],
          ],
        );
      },
    );
  }
}

/// Giro 20 (S90): rows without holes; the last row shares the width.
Widget _rows(BuildContext context, List<TripMoreItem> items, int columns) {
  final height =
      _tileHeight * MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 1.6);
  return Column(
    children: [
      for (var i = 0; i < items.length; i += columns)
        Padding(
          padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm2),
          child: SizedBox(
            height: height,
            child: Row(
              children: [
                for (final (n, item)
                    in items.skip(i).take(columns).indexed) ...[
                  if (n > 0) const SizedBox(width: AmaterasuSpacing.sm2),
                  Expanded(
                    child: _Tile(
                      item: item,
                      onTap: () => context.go(item.route),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
    ],
  );
}

class _Tile extends StatelessWidget {
  const _Tile({required this.item, required this.onTap});

  final TripMoreItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Tooltip(
    // Giro 20 (S90): no hint over the name; the description stays for
    // screen readers.
    message: amaterasuPuntiMinoriEnabled ? '' : item.subtitle,
    child: Semantics(
      button: true,
      label: '${item.title}. ${item.subtitle}',
      excludeSemantics: true,
      child: AmaterasuCardSurface(
        key: Key('more-tile-${item.id}'),
        onTap: onTap,
        padding: const EdgeInsets.all(AmaterasuSpacing.sm2),
        today: AmaterasuCardLook(
          color: AmaterasuColors.surfaceWarm,
          radius: AmaterasuRadius.legacy18,
          border: AmaterasuColors.borderAccent.withValues(alpha: 0.6),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TripJoinRequestBadge(
              tripId: item.requestsOf,
              child: AmaterasuIconBadge(
                icon: item.icon,
                color: AmaterasuColors.accentBudget,
              ),
            ),
            const SizedBox(height: AmaterasuSpacing.sm),
            Flexible(
              child: Text(
                item.title,
                textAlign: TextAlign.center,
                // Giro 20 (S90): names on one line.
                maxLines: amaterasuPuntiMinoriEnabled ? 1 : 2,
                softWrap: !amaterasuPuntiMinoriEnabled,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AmaterasuColors.textPrimary,
                  fontSize: AmaterasuTextSize.bodySmall,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
