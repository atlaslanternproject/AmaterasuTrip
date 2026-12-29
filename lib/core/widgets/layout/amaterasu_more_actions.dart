// Giro 20 (S77): in fondo alla scheda di un elemento al massimo 3 azioni
// in vista; le altre (Elimina sempre per ultimo) si aprono sotto con
// "Altre azioni", senza un popup sopra la scheda.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'amaterasu_action_grid.dart';

/// How many actions stay in view.
const int amaterasuActionsInView = 3;

class AmaterasuMoreActions extends StatefulWidget {
  const AmaterasuMoreActions({
    super.key,
    required this.buttons,
    required this.minHeight,
  });

  final List<Widget> buttons;
  final double minHeight;

  @override
  State<AmaterasuMoreActions> createState() => _AmaterasuMoreActionsState();
}

class _AmaterasuMoreActionsState extends State<AmaterasuMoreActions> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final all = widget.buttons;
    final l10n = AppLocalizations.of(context)!;
    return AmaterasuActionGrid(
      minHeight: widget.minHeight,
      buttons: [
        ...all.take(amaterasuActionsInView),
        if (_open)
          ...all.skip(amaterasuActionsInView)
        else
          AmaterasuButton.tertiary(
            key: const Key('info-actions-more'),
            icon: Icons.expand_more_rounded,
            label: l10n.sectionsMore,
            onPressed: () => setState(() => _open = true),
          ),
      ],
    );
  }
}
