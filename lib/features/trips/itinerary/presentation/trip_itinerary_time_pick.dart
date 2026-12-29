// Giro 20 (D26): accanto ai campi dell'ora dell'Itinerario un orologio che
// apre il selettore dell'ora; si può sempre anche scrivere a mano. L'ora
// scelta finisce nel campo come "HH:MM".

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/format/amaterasu_time_text.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripItineraryTimePick extends StatelessWidget {
  const TripItineraryTimePick({
    super.key,
    required this.controller,
    required this.onPicked,
  });

  final TextEditingController controller;
  final VoidCallback onPicked;

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: AppLocalizations.of(context)!.itineraryTimePick,
    icon: const Icon(Icons.schedule_rounded),
    onPressed: () async {
      final now = AmaterasuTimeText.of(controller.text);
      final parts = (now is AmaterasuTimeOk ? now.value : '09:00').split(':');
      final picked = await showTimePicker(
        context: context,
        initialTime: TimeOfDay(
          hour: int.parse(parts[0]),
          minute: int.parse(parts[1]),
        ),
      );
      if (picked == null) return;
      controller.text =
          '${picked.hour.toString().padLeft(2, '0')}:'
          '${picked.minute.toString().padLeft(2, '0')}';
      onPicked();
    },
  );
}
