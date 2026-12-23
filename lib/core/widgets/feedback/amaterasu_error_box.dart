// Riquadro di errore unico: icona, messaggio che dice perché è successo e
// cosa fare (dai file di traduzione) e, se c'è, il codice tecnico piccolo
// da comunicare all'assistenza. Letto subito dai lettori di schermo. Con
// la mascotte accesa, negli errori di rete Hikari "preoccupata" prende il
// posto dell'icona; con [hikari] sempre, con [codeClosed] il codice sta
// dietro un piccolo "Dettagli" chiuso (sesto giro, decisione 2).

import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../config/amaterasu_flags.dart';
import '../../theme/amaterasu_colors.dart';
import '../../theme/amaterasu_radius.dart';
import '../../theme/amaterasu_spacing.dart';
import '../mascot/amaterasu_mascot.dart';
import '../mascot/hikari_mood.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';

/// Size of Hikari in the error box.
const double amaterasuErrorMascotSize = 56;

/// Technical codes that mean "connection problem".
final RegExp amaterasuNetworkCode = RegExp(
  r'network|unavailable|deadline|timeout|offline',
);

class AmaterasuErrorBox extends StatelessWidget {
  const AmaterasuErrorBox({
    super.key,
    required this.message,
    this.code,
    this.onRetry,
    this.hikari = false,
    this.codeClosed = false,
  });

  /// Hikari "preoccupata" also when the error is not about the network.
  final bool hikari;

  /// The technical code behind a closed "Dettagli".
  final bool codeClosed;

  /// Why it happened and what to do, from lib/l10n.
  final String message;

  /// Technical code (e.g. permission-denied); null = none.
  final String? code;

  /// Shows "Riprova" when not null.
  final VoidCallback? onRetry;

  bool get isNetwork => code != null && amaterasuNetworkCode.hasMatch(code!);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.all(AmaterasuSpacing.md),
        decoration: BoxDecoration(
          color: AmaterasuColors.error.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(AmaterasuRadius.md),
          border: Border.all(
            color: AmaterasuColors.error.withValues(alpha: 0.40),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (amaterasuMascotEnabled && (isNetwork || hikari))
              const AmaterasuMascot(
                key: Key('error-hikari'),
                mood: HikariMoods.networkError,
                size: amaterasuErrorMascotSize,
              )
            else
              Icon(
                isNetwork
                    ? Icons.wifi_off_rounded
                    : Icons.warning_amber_rounded,
                color: AmaterasuColors.error,
              ),
            const SizedBox(width: AmaterasuSpacing.sm),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message,
                    style: const TextStyle(
                      color: AmaterasuColors.textPrimary,
                      fontSize: AmaterasuTextSize.body,
                    ),
                  ),
                  if (code != null && codeClosed)
                    ExpansionTile(
                      key: const Key('error-details'),
                      tilePadding: EdgeInsets.zero,
                      dense: true,
                      shape: const Border(),
                      collapsedShape: const Border(),
                      title: Text(
                        l10n.uiErrorDetails,
                        style: const TextStyle(
                          color: AmaterasuColors.textMuted,
                          fontSize: AmaterasuTextSize.label,
                        ),
                      ),
                      children: [
                        SelectableText(
                          l10n.uiErrorCode(code!),
                          style: const TextStyle(
                            color: AmaterasuColors.textMuted,
                            fontSize: AmaterasuTextSize.label,
                          ),
                        ),
                      ],
                    )
                  else if (code != null) ...[
                    const SizedBox(height: AmaterasuSpacing.xs),
                    SelectableText(
                      l10n.uiErrorCode(code!),
                      style: const TextStyle(
                        color: AmaterasuColors.textMuted,
                        fontSize: AmaterasuTextSize.label,
                      ),
                    ),
                  ],
                  if (onRetry != null)
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: onRetry,
                        child: Text(l10n.uiErrorRetry),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
