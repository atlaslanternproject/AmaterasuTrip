// Sezione dell'editor degli alloggi: dalla 1.92.0 (COERENZA D2/D3) è il
// blocco a tendina comune delle sezioni nuove (TripSectionBlock): titolo
// flessibile con icona e freccia, contenuto sotto.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/features/trips/sections/editor/trip_section_block.dart';

class TripStayEditorSection extends StatelessWidget {
  const TripStayEditorSection({
    super.key,
    required this.title,
    required this.icon,
    required this.children,
  });

  final String title;
  final IconData icon;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) =>
      TripSectionBlock(title: title, icon: icon, children: children);
}
