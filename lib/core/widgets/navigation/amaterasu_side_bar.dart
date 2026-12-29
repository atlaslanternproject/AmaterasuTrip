// Barra laterale della navigazione (passo 5a): stretta sul tablet (icona e
// nome sotto, larga AmaterasuLayout.railWidth) e larga sul computer (logo in
// alto, icona e nome in riga, larga AmaterasuLayout.sideBarWidth). Stesse
// voci e stessi colori della barra in basso. Con amaterasuTripSideBarEnabled
// la barra larga usa le stesse voci della barra del viaggio (decisione 6).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_logo.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_surfaces.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_tones.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'amaterasu_nav_destinations.dart';
import 'amaterasu_side_bar_tile.dart';

class AmaterasuSideBar extends StatelessWidget {
  const AmaterasuSideBar({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
    required this.wide,
  });

  final List<AmaterasuNavDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final bool wide;

  @override
  Widget build(BuildContext context) => Container(
    key: Key(wide ? 'amaterasu-side-bar' : 'amaterasu-rail'),
    width: wide ? AmaterasuLayout.sideBarWidth : AmaterasuLayout.railWidth,
    decoration: const BoxDecoration(
      color: amaterasuSpacesV2Enabled
          ? AmaterasuColors.surfaceDeep
          : AmaterasuColors.surfaceBlack,
      border: Border(
        right: BorderSide(color: AmaterasuLegacySurfaces.cFF3A211B),
      ),
    ),
    child: SafeArea(
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: AmaterasuSpacing.md),
        children: [
          if (wide)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AmaterasuSpacing.md,
                0,
                AmaterasuSpacing.md,
                AmaterasuSpacing.lg,
              ),
              child: amaterasuTransparentLogoEnabled
                  ? const AmaterasuLogo.mark()
                  : Image.asset(
                      'assets/branding/amaterasu_logo_completo.png',
                      height: 56,
                      alignment: AlignmentDirectional.centerStart,
                      semanticLabel: AppLocalizations.of(context)!.appName,
                    ),
            ),
          for (final (i, d) in destinations.indexed)
            if (wide && amaterasuTripSideBarEnabled)
              AmaterasuSideBarTile(
                icon: i == selectedIndex ? d.selectedIcon : d.icon,
                label: d.label,
                selected: i == selectedIndex,
                onTap: () => onSelected(i),
              )
            else
              _Item(
                destination: d,
                selected: i == selectedIndex,
                wide: wide,
                onTap: () => onSelected(i),
              ),
        ],
      ),
    ),
  );
}

class _Item extends StatelessWidget {
  const _Item({
    required this.destination,
    required this.selected,
    required this.wide,
    required this.onTap,
  });

  final AmaterasuNavDestination destination;
  final bool selected;
  final bool wide;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? AmaterasuColors.accentOrangeLight
        : AmaterasuLegacyTones.cFFD9784A;
    final icon = Icon(
      selected ? destination.selectedIcon : destination.icon,
      color: color,
      size: 26,
    );
    final label = Text(
      destination.label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: wide ? TextAlign.start : TextAlign.center,
      style: TextStyle(
        fontSize: wide ? AmaterasuTextSize.body : AmaterasuTextSize.label,
        fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
        color: selected
            ? AmaterasuLegacyTones.cFFFFB06A
            : AmaterasuLegacyTones.cFFE8D8C8,
      ),
    );
    return Semantics(
      selected: selected,
      button: true,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: !wide && amaterasuPuntiMinoriEnabled
              ? AmaterasuSpacing.xs
              : AmaterasuSpacing.sm,
          vertical: AmaterasuSpacing.xs,
        ),
        child: Material(
          color: selected
              ? AmaterasuColors.borderAccent.withValues(alpha: 0.35)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
          child: InkWell(
            borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
            onTap: onTap,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: AmaterasuLayout.minTouch,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: !wide && amaterasuPuntiMinoriEnabled
                      ? AmaterasuSpacing.xs
                      : AmaterasuSpacing.sm,
                  vertical: AmaterasuSpacing.sm,
                ),
                child: wide
                    ? Row(
                        children: [
                          icon,
                          const SizedBox(width: AmaterasuSpacing.sm2),
                          Expanded(child: label),
                        ],
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          icon,
                          const SizedBox(height: AmaterasuSpacing.xs),
                          // Giro 20 (S110, D16, D33): the whole word, a
                          // little smaller, never "Impost…".
                          if (amaterasuPuntiMinoriEnabled)
                            FittedBox(
                              key: const Key('side-bar-label-fit'),
                              fit: BoxFit.scaleDown,
                              child: Text(
                                destination.label,
                                maxLines: 1,
                                style: label.style,
                              ),
                            )
                          else
                            label,
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
