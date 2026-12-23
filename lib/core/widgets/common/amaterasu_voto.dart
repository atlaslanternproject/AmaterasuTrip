// Voto unico SS/S/A/B (quinto giro, blocco F): la stessa pillola per la
// priorità di luoghi salvati, shopping e bucket list, con un tono per
// livello (SS il più acceso) e il nome letto dai lettori di schermo.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_status_pill.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// The levels, from the most to the least important.
const amaterasuVotoLevels = ['SS', 'S', 'A', 'B'];

/// The level of an average vote from 0 to 10 (same thresholds as the
/// bucket list group vote); null = nobody voted.
String? amaterasuVotoFromAverage(double? average) => average == null
    ? null
    : average >= 8.5
    ? 'SS'
    : average >= 6
    ? 'S'
    : average >= 3
    ? 'A'
    : 'B';

/// The tone of a level (unknown levels look like B).
Color amaterasuVotoColor(String level) => switch (level) {
  'SS' => AmaterasuColors.accentFlame,
  'S' => AmaterasuColors.accentAmber,
  'A' => AmaterasuColors.accentGold,
  _ => AmaterasuColors.textMuted,
};

class AmaterasuVoto extends StatelessWidget {
  const AmaterasuVoto({super.key, required this.level});

  final String level;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Semantics(
      label: l10n.votoSemantics(level),
      excludeSemantics: true,
      child: AmaterasuStatusPill(
        label: level,
        color: amaterasuVotoColor(level),
        icon: level == 'SS' ? Icons.local_fire_department_rounded : null,
      ),
    );
  }
}
