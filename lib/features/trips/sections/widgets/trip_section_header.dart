// Intestazione comune delle pagine di "Altro": freccia indietro verso
// Altro, titolo grande con una riga piccola facoltativa sotto, e azioni a
// destra (il "+" delle sezioni; Aggiorna, Filtri e "+" in Itinerario).
// Usa la barra in alto unica AmaterasuPageHeader (passo 6s).

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/widgets/layout/amaterasu_page_header.dart';

class TripSectionHeader extends StatelessWidget {
  const TripSectionHeader({
    super.key,
    required this.tripId,
    required this.title,
    this.action,
    this.actions = const [],
    this.subtitle,
    this.backRoute,
    this.showBack = true,
  });

  final String tripId;
  final String title;
  final Widget? action;

  /// More icons on the right (e.g. Aggiorna, Filtri, "+"), after [action].
  final List<Widget> actions;

  /// Small line under the title (e.g. the draft label), no extra row.
  final Widget? subtitle;

  /// Where the arrow goes; Altro when null (Itinerario: the trip home).
  final String? backRoute;

  /// False on the pages of the bottom bar (no arrow: they are main pages).
  final bool showBack;

  @override
  Widget build(BuildContext context) => AmaterasuPageHeader(
    title: title,
    subtitle: subtitle,
    onBack: showBack
        ? () => context.go(backRoute ?? '/trips/$tripId/more')
        : null,
    actions: [?action, ...actions],
  );
}
