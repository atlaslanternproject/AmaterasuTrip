// Campi di scelta riusati dagli editor delle sezioni: giorno e ora con
// pulsante "togli" e testo di data e ora per le viste.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_unsaved_scan.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_dates.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// Button that picks a calendar day; with [onClear] it can be removed.
class TripSectionDayButton extends StatelessWidget {
  const TripSectionDayButton({
    super.key,
    required this.fieldKey,
    required this.label,
    required this.value,
    required this.onChanged,
    this.onClear,
    this.initial,
  });

  final String fieldKey;
  final String label;
  final DateTime? value;
  final ValueChanged<DateTime> onChanged;
  final VoidCallback? onClear;

  /// Day shown first in the calendar when there is no value.
  final DateTime? initial;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final day = value;
    final text = day == null
        ? l10n.sectionsDateNone
        : AmaterasuDates.day(context, day);
    return _Picker(
      value: day,
      button: OutlinedButton.icon(
        key: Key(fieldKey),
        onPressed: () async {
          final picked = await showDatePicker(
            context: context,
            initialDate: day ?? initial ?? DateTime.now(),
            firstDate: DateTime(2000),
            lastDate: DateTime(2100),
          );
          if (picked != null) onChanged(picked);
        },
        icon: const Icon(
          (amaterasuRoundedIconsEnabled
              ? Icons.event_rounded
              : Icons.event_outlined),
          size: 18,
        ),
        label: Text('$label: $text'),
      ),
      onClear: day == null ? null : onClear,
      clearKey: '$fieldKey-clear',
    );
  }
}

/// Button that picks a time "HH:MM"; it can always be removed.
class TripSectionTimeButton extends StatelessWidget {
  const TripSectionTimeButton({
    super.key,
    required this.fieldKey,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String fieldKey;
  final String label;
  final String? value;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final time = value;
    return _Picker(
      value: value,
      button: TextButton.icon(
        key: Key(fieldKey),
        onPressed: () async {
          final parts = (time ?? '09:00').split(':');
          final picked = await showTimePicker(
            context: context,
            initialTime: TimeOfDay(
              hour: int.parse(parts[0]),
              minute: int.parse(parts[1]),
            ),
          );
          if (picked == null) return;
          onChanged(
            '${picked.hour.toString().padLeft(2, '0')}:'
            '${picked.minute.toString().padLeft(2, '0')}',
          );
        },
        icon: const Icon(
          (amaterasuRoundedIconsEnabled
              ? Icons.schedule_rounded
              : Icons.schedule),
          size: 18,
        ),
        label: Text(
          '$label: ${time == null ? l10n.sectionsTimeNone : AmaterasuDates.time(context, time)}',
        ),
      ),
      onClear: time == null ? null : () => onChanged(null),
      clearKey: '$fieldKey-clear',
    );
  }
}

class _Picker extends StatelessWidget {
  const _Picker({
    required this.value,
    required this.button,
    this.onClear,
    required this.clearKey,
  });

  /// Giro 20: compared by the unsaved guard of the form.
  final Object? value;
  final Widget button;
  final VoidCallback? onClear;
  final String clearKey;

  @override
  Widget build(BuildContext context) => Wrap(
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      AmaterasuGuardValue(value: value, child: button),
      if (onClear != null)
        IconButton(
          key: Key(clearKey),
          tooltip: AppLocalizations.of(context)!.sectionsClear,
          onPressed: onClear,
          icon: const Icon(
            (amaterasuRoundedIconsEnabled ? Icons.close_rounded : Icons.close),
            size: 18,
            color: AmaterasuColors.textSecondary,
          ),
        ),
    ],
  );
}

/// "Wed 12 Apr 2027 · 14:30" style text for a day and optional time.
String tripSectionWhen(BuildContext context, DateTime? day, String? time) {
  if (day == null) {
    return time == null ? '' : AmaterasuDates.time(context, time);
  }
  final date = AmaterasuDates.day(context, day);
  return time == null ? date : '$date · ${AmaterasuDates.time(context, time)}';
}

/// Same calendar day text as saved in Firestore (YYYY-MM-DD).
String tripSectionDayCode(DateTime day) => TripStayDates.format(day);
