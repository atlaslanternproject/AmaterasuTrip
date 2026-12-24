// Nono giro, blocco B (G17): al posto del sole che gira per sempre, un
// viaggio cancellato o senza permesso mostra Hikari con "Questo viaggio non
// esiste più" e il pulsante per tornare ai Viaggi. Vale anche per i link
// alle sezioni (/more/...), perché sta nella cornice del viaggio. Giro 14
// (punto 24): con [page] è anche la pagina "Questa pagina non esiste".

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripNotFoundView extends StatelessWidget {
  const TripNotFoundView({super.key, this.page = false});

  /// An address that leads nowhere, not a missing trip.
  final bool page;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      key: Key(page ? 'page-not-found' : 'trip-not-found'),
      backgroundColor: AmaterasuColors.page,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AmaterasuSpacing.lg),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AmaterasuLayout.messageMaxWidth,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (amaterasuMascotEnabled)
                    const AmaterasuMascot(
                      key: Key('trip-not-found-hikari'),
                      mood: HikariMoods.emptySearch,
                      size: 120,
                    ),
                  const SizedBox(height: AmaterasuSpacing.md),
                  Text(
                    page ? l10n.pageNotFoundTitle : l10n.tripNotFoundTitleB,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AmaterasuColors.textPrimary,
                      fontSize: AmaterasuTextSize.title,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AmaterasuSpacing.sm),
                  Text(
                    page ? l10n.pageNotFoundBody : l10n.tripNotFoundBodyB,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AmaterasuColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AmaterasuSpacing.lg),
                  AmaterasuButton.primary(
                    key: const Key('trip-not-found-back'),
                    icon: Icons.luggage_rounded,
                    label: l10n.tripNotFoundBackB,
                    onPressed: () => context.go('/trips'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
