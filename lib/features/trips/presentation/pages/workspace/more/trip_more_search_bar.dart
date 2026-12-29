// Barra "Cerca" in cima alla pagina Altro: apre la ricerca in tutte le
// sezioni del viaggio (sul computer non c'è: basta quella generale, giro
// 20, S87).

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripMoreSearchBar extends StatelessWidget {
  const TripMoreSearchBar({super.key, required this.tripId});

  final String tripId;

  static const Color _surfaceColor = AmaterasuColors.surfaceWarm;
  static const Color _borderColor = AmaterasuColors.borderAccent;
  static const Color _accentColor = AmaterasuColors.accentBudget;
  static const Color _secondaryTextColor = AmaterasuColors.textSecondary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Material(
      color: _surfaceColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AmaterasuRadius.md),
        side: const BorderSide(color: _borderColor),
      ),
      child: InkWell(
        key: const Key('more-search'),
        borderRadius: BorderRadius.circular(AmaterasuRadius.md),
        onTap: () => context.go('/trips/$tripId/more/search'),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AmaterasuSpacing.md,
            vertical: AmaterasuSpacing.legacy14,
          ),
          child: Row(
            children: [
              const Icon(Icons.search_rounded, color: _accentColor),
              const SizedBox(width: AmaterasuSpacing.sm2),
              Expanded(
                child: Text(
                  l10n.tripMoreSearchSubtitle,
                  style: const TextStyle(
                    color: _secondaryTextColor,
                    fontSize: AmaterasuTextSize.body,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
