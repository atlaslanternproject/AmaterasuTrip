// Pagina "Accessibilità" delle Impostazioni (decisione 8, tavola
// Accessibilita): grandezza del testo (la stessa di Aspetto), font per la
// dislessia, spazio, grassetto, riduci animazioni e avvisi più lunghi.
// Con amaterasuSpacesV2Enabled le voci di ogni gruppo stanno in una card.

import 'package:flutter/material.dart';
import 'accessibility_tile.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/accessibility/amaterasu_accessibility.dart';
import 'package:amaterasutrip/core/appearance/amaterasu_appearance.dart';
import 'package:amaterasutrip/core/appearance/amaterasu_appearance_provider.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_chips.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_group_label.dart';

class AccessibilityPage extends ConsumerWidget {
  const AccessibilityPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final a = ref.watch(amaterasuAccessibilityProvider);
    final look = ref.watch(amaterasuAppearanceProvider);
    void set(AmaterasuAccessibility v) =>
        ref.read(amaterasuAccessibilityProvider.notifier).update(v);
    Widget group(String text) => AmaterasuGroupLabel(text);
    Widget toggle(
      String key,
      String title,
      String? subtitle,
      bool value,
      ValueChanged<bool> onChanged,
    ) => amaterasuImpostazioniUnicheEnabled
        ? accessibilityTile(key, title, subtitle, value, onChanged)
        : SwitchListTile(
            key: Key('access-$key'),
            contentPadding: EdgeInsets.zero,
            value: value,
            onChanged: onChanged,
            title: Text(
              title,
              style: const TextStyle(color: AmaterasuColors.textPrimary),
            ),
            subtitle: subtitle == null
                ? null
                : Text(
                    subtitle,
                    style: const TextStyle(
                      color: AmaterasuColors.textSecondary,
                    ),
                  ),
          );
    // Voci di un gruppo: in una card con i divisori (tavola Accessibilita);
    // spento, una sotto l'altra come prima.
    List<Widget> card(List<Widget> items) =>
        !amaterasuSpacesV2Enabled || amaterasuImpostazioniUnicheEnabled
        ? items
        : [
            AmaterasuCardSurface(
              common: true,
              today: const AmaterasuCardLook(radius: AmaterasuRadius.lg2),
              padding: const EdgeInsets.symmetric(
                horizontal: AmaterasuSpacing.md,
                vertical: AmaterasuSpacing.sm,
              ),
              child: Material(
                type: MaterialType.transparency,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final (i, w) in items.indexed) ...[
                      if (i > 0 &&
                          w is! SizedBox &&
                          items[i - 1] is! Text &&
                          items[i - 1] is! SizedBox)
                        const Divider(
                          height: AmaterasuSpacing.sm,
                          color: AmaterasuColors.borderWarm,
                        ),
                      w,
                    ],
                  ],
                ),
              ),
            ),
          ];
    return Scaffold(
      backgroundColor: AmaterasuColors.page,
      appBar: AppBar(
        backgroundColor: AmaterasuColors.page,
        elevation: 0,
        title: Text(
          l10n.settingsAccessibility,
          style: const TextStyle(
            color: AmaterasuColors.textPrimary,
            fontSize: AmaterasuTextSize.display,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ListView(
        key: const Key('accessibility-page'),
        padding: const EdgeInsets.fromLTRB(
          amaterasuSpacesV2Enabled
              ? AmaterasuSpacing.md
              : AmaterasuSpacing.legacy20,
          AmaterasuSpacing.xs,
          amaterasuSpacesV2Enabled
              ? AmaterasuSpacing.md
              : AmaterasuSpacing.legacy20,
          AmaterasuSpacing.xl,
        ),
        children: [
          group(l10n.accessReading),
          ...card([
            Text(
              l10n.appearanceTextSize,
              style: const TextStyle(color: AmaterasuColors.textPrimary),
            ),
            const SizedBox(height: AmaterasuSpacing.xs),
            TripSectionChoices<int>(
              keyPrefix: 'access-text',
              values: AmaterasuAppearance.textScales,
              codeOf: (v) => '$v',
              labelOf: (v) => '$v%',
              selected: look.textScale,
              onChanged: (v) {
                if (v == null) return;
                ref
                    .read(amaterasuAppearanceProvider.notifier)
                    .update(look.copyWith(textScale: v));
              },
            ),
            toggle(
              'dyslexia',
              l10n.accessDyslexia,
              amaterasuLexendEnabled
                  ? l10n.accessDyslexiaSubLexend
                  : l10n.accessDyslexiaSub,
              a.dyslexiaFont,
              (v) => set(a.copy(dyslexiaFont: v)),
            ),
            toggle(
              'spacing',
              l10n.accessSpacing,
              null,
              a.moreSpacing,
              (v) => set(a.copy(moreSpacing: v)),
            ),
            toggle(
              'bold',
              l10n.accessBold,
              null,
              a.boldText,
              (v) => set(a.copy(boldText: v)),
            ),
          ]),
          group(l10n.accessMotion),
          ...card([
            toggle(
              'motion',
              l10n.accessReduceMotion,
              l10n.accessReduceMotionSub,
              a.reduceMotion,
              (v) => set(a.copy(reduceMotion: v)),
            ),
            toggle(
              'toasts',
              l10n.accessLongToasts,
              l10n.accessLongToastsSub,
              a.longToasts,
              (v) => set(a.copy(longToasts: v)),
            ),
          ]),
          const SizedBox(height: AmaterasuSpacing.md),
          Text(
            l10n.accessNote,
            style: const TextStyle(color: AmaterasuColors.textMuted),
          ),
        ],
      ),
    );
  }
}
