// "Altro" a griglia (passo 6h, approvato; dietro amaterasuMoreGridEnabled):
// tre gruppi (Organizza, Strumenti, Viaggio) con titolo e card in due
// colonne; una colonna sola se lo spazio non basta.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_group_label.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_more_card.dart';
import 'trip_more_groups.dart';

class TripMoreGrid extends StatelessWidget {
  const TripMoreGrid({super.key, required this.tripId});

  final String tripId;

  @override
  Widget build(BuildContext context) {
    final groups = tripMoreGroups(AppLocalizations.of(context)!, tripId);
    return LayoutBuilder(
      builder: (context, box) {
        final columns = box.maxWidth >= AmaterasuLayout.twoColumnsFrom ? 2 : 1;
        return ListView(
          key: const Key('more-grid'),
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
              for (var r = 0; r < items.length; r += columns)
                Padding(
                  padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm2),
                  child: IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var c = 0; c < columns; c++) ...[
                          if (c > 0)
                            const SizedBox(width: AmaterasuSpacing.sm2),
                          Expanded(
                            child: r + c < items.length
                                ? TripMoreCard(
                                    item: items[r + c],
                                    onTap: () => context.go(items[r + c].route),
                                  )
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
            ],
          ],
        );
      },
    );
  }
}
