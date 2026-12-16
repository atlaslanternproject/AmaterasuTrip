// Barra di navigazione in basso dell'app: la stessa per la shell globale
// (Home, Viaggi, Impostazioni) e per quella del viaggio (Viaggio,
// Itinerario, Bucket list, Altro). Le voci arrivano da
// amaterasu_nav_destinations.dart (passo 5a del 15/12/2026).

import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_surfaces.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_tones.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'amaterasu_nav_destinations.dart';
import 'amaterasu_nav_flame.dart';

class AmaterasuBottomBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  /// The voices; the global ones (Home, Viaggi, Impostazioni) when null.
  final List<AmaterasuNavDestination>? destinations;
  const AmaterasuBottomBar({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.destinations,
  });
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final voices = destinations ?? amaterasuGlobalDestinations(l10n);

    return Container(
      decoration: const BoxDecoration(
        color: AmaterasuColors.surfaceBlack,
        border: Border(
          top: BorderSide(color: AmaterasuLegacySurfaces.cFF3A211B, width: 1),
        ),
      ),
      child: NavigationBarTheme(
        data: NavigationBarThemeData(
          height: 88,
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          shadowColor: Colors.transparent,
          elevation: 0,
          indicatorColor: Colors.transparent,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
            final selected = states.contains(WidgetState.selected);

            return TextStyle(
              fontSize: AmaterasuTextSize.bodySmall,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
              color: selected
                  ? AmaterasuLegacyTones.cFFFFB06A
                  : amaterasuAncoraDaFareEnabled
                  ? AmaterasuColors.textMuted
                  : AmaterasuLegacyTones.cFFE8D8C8,
              letterSpacing: 0.2,
            );
          }),
        ),
        child: NavigationBar(
          selectedIndex: selectedIndex,
          onDestinationSelected: onDestinationSelected,
          destinations: [
            for (final d in voices)
              NavigationDestination(
                icon: _AmaterasuNavIcon(icon: d.icon),
                selectedIcon: _AmaterasuNavIcon(
                  icon: d.selectedIcon,
                  selected: true,
                ),
                label: d.label,
              ),
          ],
        ),
      ),
    );
  }
}

class _AmaterasuNavIcon extends StatelessWidget {
  final IconData icon;
  final bool selected;
  const _AmaterasuNavIcon({required this.icon, this.selected = false});
  @override
  Widget build(BuildContext context) {
    // Sesto giro, blocco F: le voci spente in grigio caldo, solo quella
    // attiva arancione.
    final iconColor = selected
        ? AmaterasuColors.accentOrangeLight
        : amaterasuAncoraDaFareEnabled
        ? AmaterasuColors.textMuted
        : AmaterasuLegacyTones.cFFD9784A;
    if (!selected) {
      return Icon(icon, size: 27, color: iconColor);
    }
    final active = Icon(
      icon,
      size: 28,
      color: AmaterasuColors.accentOrangeLight,
      shadows: const [
        Shadow(color: AmaterasuLegacyTones.cFFFF6B32, blurRadius: 4),
      ],
    );
    if (!amaterasuNavFlameEnabled) return active;
    // Step 6i: a small flame above the active voice.
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [const AmaterasuNavFlame(), active],
    );
  }
}
