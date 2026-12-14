// Etichetta colorata delle sezioni (stato, tipo, categoria…), nello stile
// delle etichette di stato degli alloggi: oggi è la pillola di stato comune
// AmaterasuStatusPill con il colore scelto (aspetto identico).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/widgets/common/amaterasu_status_pill.dart';

class TripSectionChip extends StatelessWidget {
  const TripSectionChip({
    super.key,
    required this.label,
    required this.color,
    this.icon,
  });

  final String label;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) =>
      AmaterasuStatusPill(label: label, color: color, icon: icon);
}
