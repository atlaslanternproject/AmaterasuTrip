// Riga dei giorni comune (ottavo giro, blocco K2): Itinerario e Mappa
// scelgono il giorno con la stessa striscia, su telefono e computer. Ogni
// pillola mostra la DATA ("mer 18 ago", nel formato scelto in Aspetto),
// "Tutti" resta; senza date "Giorno 1", mai solo il numero. La riga
// scorre e il giorno scelto resta sempre in vista.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_horizontal_strip.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripDayPills extends StatelessWidget {
  const TripDayPills({
    super.key,
    required this.keyPrefix,
    required this.days,
    required this.selected,
    required this.onSelected,
    this.allLabel,
    this.dated = true,
    this.extra = const [],
  });

  /// Keys: `prefix-all` and `prefix-N` (N from 1).
  final String keyPrefix;
  final List<DateTime> days;

  /// The chosen day; null = "Tutti" (or nothing chosen).
  final DateTime? selected;
  final ValueChanged<DateTime?> onSelected;

  /// "Tutti" first when not null.
  final String? allLabel;

  /// False for a trip without dates: "Giorno 1", "Giorno 2"...
  final bool dated;

  /// More pills after the days (e.g. "Fuori dalle date"), already built.
  final List<Widget> extra;

  Widget _pill(Key key, String label, bool on, VoidCallback onTap) => Padding(
    padding: const EdgeInsets.only(right: AmaterasuSpacing.sm),
    child: ChoiceChip(
      key: key,
      label: Text(label, maxLines: 1, softWrap: false),
      selected: on,
      selectedColor: AmaterasuColors.accentBudget.withValues(alpha: 0.25),
      onSelected: (_) => onTap(),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final all = allLabel;
    final index = selected == null ? -1 : days.indexOf(selected!);
    return AmaterasuHorizontalStrip(
      keyPrefix: keyPrefix,
      height: 48,
      selected: all == null ? (index < 0 ? null : index) : index + 1,
      previousLabel: l10n.stripPrevious,
      nextLabel: l10n.stripNext,
      children: [
        if (all != null)
          _pill(Key('$keyPrefix-all'), all, selected == null, () {
            onSelected(null);
          }),
        for (final (n, d) in days.indexed)
          _pill(
            Key('$keyPrefix-${n + 1}'),
            dated
                ? AmaterasuDates.dayPill(context, d)
                : l10n.itineraryDayNumberK2(n + 1),
            d == selected,
            () => onSelected(d),
          ),
        ...extra,
      ],
    );
  }
}
