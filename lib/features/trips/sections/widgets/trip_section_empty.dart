// Stato vuoto di una sezione: icona grande, un breve testo e il pulsante
// per aggiungere il primo elemento, centrati come negli alloggi. Con la
// mascotte accesa Hikari "indica" prende il posto dell'icona. Giro 14
// (punto 17): l'unico stato vuoto dell'app, senza riquadro.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';

class TripSectionEmpty extends StatelessWidget {
  const TripSectionEmpty({
    super.key,
    required this.keyPrefix,
    required this.icon,
    required this.text,
    required this.addLabel,
    required this.onAdd,
    this.keepButton = false,
    this.inline = false,
    this.title,
    this.boxKey,
    this.actionKey,
    this.actionIcon,
  });

  /// Icon of the button, by default "+".
  final IconData? actionIcon;

  /// Optional bold line above [text] (Alloggi).
  final String? title;

  /// Key of the column, by default "$keyPrefix-empty".
  final Key? boxKey;

  /// Key of the button.
  final Key? actionKey;

  final String keyPrefix;
  final IconData icon;
  final String text;
  final String addLabel;
  final VoidCallback onAdd;

  /// True where the button is not the page "+" (no trips, set the dates).
  final bool keepButton;

  /// Giro 11 (A2): under other content in the same scrolling area (no
  /// centring, no scroll view of its own, a smaller Hikari).
  final bool inline;

  @override
  Widget build(BuildContext context) {
    final box = Padding(
      padding: const EdgeInsets.all(AmaterasuSpacing.lg),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AmaterasuLayout.messageMaxWidth,
        ),
        child: Column(
          key: boxKey ?? Key('$keyPrefix-empty'),
          mainAxisSize: MainAxisSize.min,
          children: [
            if (amaterasuMascotEnabled)
              AmaterasuMascot(
                key: Key('$keyPrefix-empty-hikari'),
                mood: HikariMoods.emptySection,
                // P41: larger in empty pages (settimo giro).
                size: inline ? 96 : (amaterasuPiccoliEnabled ? 144 : 96),
              )
            else
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: AmaterasuColors.accentBudget.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(AmaterasuRadius.lg2),
                ),
                child: Icon(
                  icon,
                  size: 36,
                  color: AmaterasuColors.accentBudget,
                ),
              ),
            const SizedBox(height: AmaterasuSpacing.md),
            if (title != null) ...[
              Text(
                title!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AmaterasuColors.textPrimary,
                  fontSize: AmaterasuTextSize.number,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AmaterasuSpacing.sm),
            ],
            Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AmaterasuColors.textSecondary,
                fontSize: AmaterasuTextSize.body,
              ),
            ),
            // Settimo giro, blocco B (P39): one way to add, the common
            // "+" of the page; no second button here.
            if (keepButton || !amaterasuPiuFiltriEnabled) ...[
              const SizedBox(height: AmaterasuSpacing.md),
              AmaterasuButton.primary(
                key: actionKey,
                onPressed: onAdd,
                icon:
                    actionIcon ??
                    (amaterasuRoundedIconsEnabled
                        ? Icons.add_rounded
                        : Icons.add),
                label: addLabel,
              ),
            ],
          ],
        ),
      ),
    );
    if (inline) return Center(child: box);
    return Center(child: SingleChildScrollView(child: box));
  }
}
