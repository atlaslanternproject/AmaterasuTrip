// Suggerimento di Hikari della schermata aperta (blocco J,
// amaterasuTipsEnabled): in basso, sopra la barra, lo stesso HikariTip di
// sempre scelto dal percorso della pagina. Si vede una volta sola; non c'è
// senza rete (lì parla la card "Senza rete"). Blocco B: con
// amaterasuLucienPopupsEnabled è un popup al centro (correzioni 16/12, 6).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/network/amaterasu_online_provider.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_tip.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_tip_routes.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class HikariTipOverlay extends ConsumerWidget {
  const HikariTipOverlay({super.key, required this.router});

  final GoRouter router;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(amaterasuOnlineProvider)) return const SizedBox.shrink();
    return ListenableBuilder(
      listenable: router.routerDelegate,
      builder: (context, _) {
        final path = router.routerDelegate.currentConfiguration.uri.path;
        final id = hikariTipIdFor(path);
        final l10n = Localizations.of<AppLocalizations>(
          context,
          AppLocalizations,
        );
        if (id == null || l10n == null) return const SizedBox.shrink();
        if (amaterasuLucienPopupsEnabled) {
          return Material(
            type: MaterialType.transparency,
            child: HikariTip(
              key: ValueKey('tip-$id'),
              id: 'page.$id',
              text: hikariTipText(l10n, id),
              popup: true,
            ),
          );
        }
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
                  child: HikariTip(
                    key: ValueKey('tip-$id'),
                    id: 'page.$id',
                    text: hikariTipText(l10n, id),
                    framed: true,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
