// Riga di un link leggibile (giro 11, J, 2.1.0): l'indirizzo per intero,
// che va a capo invece di uscire dallo schermo, e il pulsante "Copia".
// Giro 14 (punto 19): Copia e le altre azioni nella stessa griglia comune,
// con la stessa altezza e distanze uguali.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_action_grid.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_readable_links_actions.dart';

class TripReadableLinkRow extends StatelessWidget {
  const TripReadableLinkRow({
    super.key,
    required this.keyPrefix,
    required this.url,
    this.actions = const [],
  });

  /// The other buttons of the link (Rigenera, Revoca...), after Copia.
  final List<Widget> actions;

  final String keyPrefix;
  final String url;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SelectableText(
        url,
        key: Key('$keyPrefix-url'),
        style: const TextStyle(color: AmaterasuColors.textPrimary),
      ),
      const SizedBox(height: AmaterasuSpacing.sm),
      AmaterasuActionGrid(
        buttons: [
          AmaterasuButton.secondary(
            key: Key('$keyPrefix-copy'),
            icon: Icons.copy_rounded,
            label: AppLocalizations.of(context)!.readableLinksCopy,
            onPressed: () => copyReadableLink(context, url),
          ),
          ...actions,
        ],
      ),
    ],
  );
}
