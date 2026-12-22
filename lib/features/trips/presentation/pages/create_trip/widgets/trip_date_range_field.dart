// Date del Nuovo viaggio in un solo campo (ottavo giro, blocco A,
// amaterasuNuovoViaggioEnabled): un tocco apre un calendario a intervallo
// (partenza e ritorno insieme) con i colori del tema; il periodo scelto si
// legge con il formattatore comune.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';

import 'package:amaterasutrip/core/format/amaterasu_format.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripDateRangeField extends StatelessWidget {
  const TripDateRangeField({
    super.key,
    required this.start,
    required this.end,
    required this.onPicked,
  });

  final DateTime? start;
  final DateTime? end;
  final void Function(DateTime start, DateTime end) onPicked;

  Future<void> _open(BuildContext context) async {
    final now = DateTime.now();
    final from = start, to = end;
    final range = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 10),
      initialDateRange: from == null || to == null
          ? null
          : DateTimeRange(start: from, end: to),
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      // Nono giro, blocco G: a centred popup, not the whole screen.
      builder: amaterasuCalendarioPopupEnabled
          ? (context, child) => Center(
              child: ConstrainedBox(
                key: const Key('create-trip-dates-popup'),
                constraints: const BoxConstraints(
                  maxWidth: AmaterasuLayout.messageMaxWidth,
                  maxHeight: AmaterasuLayout.calendarMaxHeight,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(AmaterasuSpacing.md),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AmaterasuRadius.lg),
                    child: child,
                  ),
                ),
              ),
            )
          : null,
    );
    if (range != null) onPicked(range.start, range.end);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final from = start, to = end;
    final chosen = from != null && to != null;
    final locale = Localizations.localeOf(context).toLanguageTag();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.createTripDatesV2,
          style: const TextStyle(
            color: AmaterasuColors.textSecondary,
            fontSize: AmaterasuTextSize.bodySmall,
          ),
        ),
        const SizedBox(height: AmaterasuSpacing.xs),
        Material(
          color: AmaterasuColors.surfaceWarm,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AmaterasuRadius.md),
            side: const BorderSide(color: AmaterasuColors.borderWarm),
          ),
          child: InkWell(
            key: const Key('create-trip-dates'),
            borderRadius: BorderRadius.circular(AmaterasuRadius.md),
            onTap: () => _open(context),
            child: Padding(
              padding: const EdgeInsets.all(AmaterasuSpacing.md),
              child: Row(
                children: [
                  const Icon(
                    Icons.date_range_rounded,
                    color: AmaterasuColors.accentBudget,
                  ),
                  const SizedBox(width: AmaterasuSpacing.sm2),
                  Expanded(
                    child: Text(
                      chosen
                          ? amaterasuFormatPeriodo(from, to, locale)
                          : l10n.createTripDatesPickV2,
                      style: TextStyle(
                        color: chosen
                            ? AmaterasuColors.textPrimary
                            : AmaterasuColors.textMuted,
                        fontSize: AmaterasuTextSize.body,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
