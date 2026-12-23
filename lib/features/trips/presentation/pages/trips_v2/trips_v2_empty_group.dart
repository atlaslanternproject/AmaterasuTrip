// Viaggi filtrati su un gruppo senza viaggi (nono giro, blocco G): Hikari,
// una frase e "Mostra tutti", invece di una pagina vuota sotto i Filtri.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripsV2EmptyGroup extends StatelessWidget {
  const TripsV2EmptyGroup({super.key, required this.onShowAll});

  final VoidCallback onShowAll;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      key: const Key('trips-empty-group'),
      padding: const EdgeInsets.all(AmaterasuSpacing.lg),
      child: Column(
        children: [
          const AmaterasuMascot(mood: HikariMoods.emptySearch, size: 112),
          const SizedBox(height: AmaterasuSpacing.md),
          Text(
            l10n.tripsEmptyGroupG,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AmaterasuColors.textSecondary,
              fontSize: AmaterasuTextSize.body,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.md),
          AmaterasuButton.secondary(
            key: const Key('trips-empty-group-all'),
            onPressed: onShowAll,
            label: l10n.tripsEmptyGroupAllG,
          ),
        ],
      ),
    );
  }
}
