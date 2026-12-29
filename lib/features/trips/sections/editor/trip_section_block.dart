// Blocco di un editor delle sezioni: sezione a tendina condivisa
// (AmaterasuFoldSection) con icona, titolo, riepilogo da chiusa e freccia.
// Si apre da solo quando contiene un errore ([forceOpen]). Con [detail]
// (o dentro TripSectionDetail) nel "Nuovo" sta sotto "Aggiungi dettagli".
// Dentro TripSectionFoldedBlocks (modifica, blocco D) parte chiuso.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/widgets/inputs/amaterasu_fold_section.dart';

class TripSectionBlock extends StatelessWidget {
  const TripSectionBlock({
    super.key,
    required this.title,
    required this.icon,
    required this.children,
    this.summary,
    this.initiallyOpen = true,
    this.forceOpen = false,
    this.detail = false,
    this.missing,
  });

  /// Giro 20 (punto 28): what is still missing here (a required field
  /// empty); a new item does not go past this step.
  final String? missing;

  final String title;
  final IconData icon;
  final List<Widget> children;
  final String? summary;
  final bool initiallyOpen;
  final bool forceOpen;

  /// Not essential: in a new item it goes under "Aggiungi dettagli".
  final bool detail;

  @override
  Widget build(BuildContext context) => AmaterasuFoldSection(
    title: title,
    icon: icon,
    summary: summary,
    initiallyOpen: initiallyOpen && !TripSectionFoldedBlocks.on(context),
    forceOpen: forceOpen,
    children: children,
  );
}

/// A block widget that is always a detail (e.g. tickets, food, extras).
abstract interface class TripSectionDetailBlock {}

/// Marks a block built by another widget as a detail (see [detail]).
class TripSectionDetail extends StatelessWidget
    implements TripSectionDetailBlock {
  const TripSectionDetail({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}

/// Modifica a tendina (blocco D, tavola Editor): i blocchi partono chiusi
/// e mostrano il loro riepilogo; si aprono al tocco.
class TripSectionFoldedBlocks extends InheritedWidget {
  const TripSectionFoldedBlocks({super.key, required super.child});

  static bool on(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<TripSectionFoldedBlocks>() !=
      null;

  @override
  bool updateShouldNotify(TripSectionFoldedBlocks oldWidget) => false;
}
