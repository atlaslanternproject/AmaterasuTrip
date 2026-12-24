// Stato vuoto di Hotel/Alloggi: titolo, spiegazione e, se serve, il
// pulsante. Con testi e pulsante diversi serve anche per "nessun alloggio
// con questi filtri". Giro 14 (punto 17): è lo stato vuoto comune
// (TripSectionEmpty), stessa posizione e forma, senza riquadro.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_empty.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripStaysEmpty extends StatelessWidget {
  const TripStaysEmpty({
    super.key,
    this.onAdd,
    this.boxKey = const Key('stays-empty'),
    this.icon = Icons.hotel_rounded,
    this.title,
    this.body,
    this.actionKey = const Key('stays-empty-add'),
    this.actionIcon = (amaterasuRoundedIconsEnabled
        ? Icons.add_rounded
        : Icons.add),
    this.actionLabel,
    this.onAction,
  });

  /// "Aggiungi alloggio" (the default action).
  final VoidCallback? onAdd;
  final Key boxKey;
  final IconData icon;
  final String? title;
  final String? body;
  final Key actionKey;
  final IconData actionIcon;
  final String? actionLabel;

  /// Replaces [onAdd] together with [actionLabel].
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final action = onAction ?? onAdd ?? () {};
    return TripSectionEmpty(
      keyPrefix: 'stays',
      boxKey: boxKey,
      icon: icon,
      title: title ?? l10n.staysEmptyTitle,
      text: body ?? l10n.staysEmptyBody,
      addLabel: actionLabel ?? l10n.staysAdd,
      onAdd: action,
      actionKey: actionKey,
      actionIcon: actionIcon,
      // Nono giro, blocco G: the page "+" adds the first stay; a different
      // action (clear the filters) keeps its button.
      keepButton:
          onAction != null || (!amaterasuAlloggiVuotoEnabled && onAdd != null),
    );
  }
}
