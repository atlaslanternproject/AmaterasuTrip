// Card fissa "Senza rete" (decisione 11, tavola SenzaRete): compare in basso
// quando il browser perde la rete, con Hikari preoccupata (le altre Hikari
// si nascondono) e sparisce da sola quando la rete torna.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/network/amaterasu_online_provider.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class AmaterasuOfflineCard extends ConsumerWidget {
  const AmaterasuOfflineCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final offline = !ref.watch(amaterasuOnlineProvider);
    if (amaterasuOfflineCardShown.value != offline) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => amaterasuOfflineCardShown.value = offline,
      );
    }
    if (!offline) return const SizedBox.shrink();
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    if (l10n == null) return const SizedBox.shrink();
    return SafeArea(
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AmaterasuSpacing.md,
            0,
            AmaterasuSpacing.md,
            AmaterasuSpacing.aboveBottomBar,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AmaterasuLayout.narrowMaxWidth,
            ),
            child: Material(
              type: MaterialType.transparency,
              child: AmaterasuCardSurface(
                key: const Key('offline-card'),
                today: AmaterasuCardLook.common(),
                padding: const EdgeInsets.all(AmaterasuSpacing.sm2),
                child: Row(
                  children: [
                    const AmaterasuMascot(
                      mood: HikariMoods.networkError,
                      size: 56,
                      keepOffline: true,
                    ),
                    const SizedBox(width: AmaterasuSpacing.sm2),
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '${l10n.offlineTitle} ',
                              style: const TextStyle(
                                color: AmaterasuColors.accentGold,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            TextSpan(text: l10n.offlineBody),
                          ],
                        ),
                        style: const TextStyle(
                          color: AmaterasuColors.textPrimary,
                        ),
                      ),
                    ),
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
