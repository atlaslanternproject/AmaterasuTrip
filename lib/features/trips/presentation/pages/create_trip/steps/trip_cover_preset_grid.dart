// Le 8 copertine pronte del nuovo viaggio (tavola NuovoViaggio3): quattro
// per riga, il nome in basso, la scelta con il bordo d'accento.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_cover_presets.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

String tripCoverPresetLabel(AppLocalizations l10n, AmaterasuCoverPreset p) =>
    switch (p) {
      AmaterasuCoverPreset.dawn => l10n.createTripCoverDawn,
      AmaterasuCoverPreset.sunset => l10n.createTripCoverSunset,
      AmaterasuCoverPreset.sea => l10n.createTripCoverSea,
      AmaterasuCoverPreset.mountain => l10n.createTripCoverMountain,
      AmaterasuCoverPreset.city => l10n.createTripCoverCity,
      AmaterasuCoverPreset.night => l10n.createTripCoverNight,
      AmaterasuCoverPreset.sakura => l10n.createTripCoverSakura,
      AmaterasuCoverPreset.sand => l10n.createTripCoverSand,
    };

class TripCoverPresetGrid extends StatelessWidget {
  const TripCoverPresetGrid({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  final AmaterasuCoverPreset? selected;
  final ValueChanged<AmaterasuCoverPreset> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return GridView.count(
      crossAxisCount: 4,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: AmaterasuSpacing.sm,
      crossAxisSpacing: AmaterasuSpacing.sm,
      childAspectRatio: 1.2,
      children: [
        for (final preset in AmaterasuCoverPreset.values)
          _PresetTile(
            preset: preset,
            label: tripCoverPresetLabel(l10n, preset),
            selected: preset == selected,
            onTap: () => onSelect(preset),
          ),
      ],
    );
  }
}

class _PresetTile extends StatelessWidget {
  const _PresetTile({
    required this.preset,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final AmaterasuCoverPreset preset;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AmaterasuRadius.sm2);
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          key: Key('create-trip-cover-${preset.name}'),
          borderRadius: radius,
          onTap: onTap,
          child: Ink(
            decoration: BoxDecoration(
              gradient: preset.gradient,
              borderRadius: radius,
              border: Border.all(
                color: selected
                    ? AmaterasuColors.accentBudget
                    : AmaterasuColors.borderWarm,
                width: selected ? 2 : 1,
              ),
            ),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: AmaterasuSpacing.xs),
                child: Text(
                  label,
                  style: const TextStyle(
                    color: AmaterasuColors.textPrimary,
                    fontSize: AmaterasuTextSize.label,
                    shadows: [Shadow(blurRadius: 4)],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
