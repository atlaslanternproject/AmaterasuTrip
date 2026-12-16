// Conferma nel pannello dell'app: icona, titolo, testo breve, pulsante
// principale e secondario. Le azioni distruttive sono rosse e chiedono una
// seconda conferma nello stesso pannello (niente popup sopra popup). Con la
// mascotte accesa, nelle azioni distruttive Hikari "seria" prende il posto
// dell'icona (o l'espressione scelta con [mascot]). Blocco B: con
// amaterasuLucienPopupsEnabled è la card comune (AmaterasuPopupCard).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_hikari_head.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'amaterasu_sheet.dart';
import 'amaterasu_confirm_lucien.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

/// Size of Hikari in the popups.
const double amaterasuPopupMascotSize = 96;

/// Hikari's expression in the popup, or null for the plain icon.
HikariMood? amaterasuConfirmMood({
  required bool enabled,
  HikariMood? mascot,
  required bool destructive,
}) {
  if (!enabled) return null;
  return mascot ?? (destructive ? HikariMoods.confirmDelete : null);
}

/// True when the user confirmed (twice for destructive actions).
Future<bool> confirmAmaterasuAction(
  BuildContext context, {
  required String title,
  required String body,
  required String confirmLabel,
  bool destructive = false,
  IconData? icon,
  String keyPrefix = 'confirm',
  String? cancelLabel,
  HikariMood? mascot,
}) async {
  final result = await showAmaterasuSheet<bool>(
    context,
    bare: true,
    builder: (_) => _ConfirmPanel(
      title: title,
      body: body,
      confirmLabel: confirmLabel,
      destructive: destructive,
      icon: icon,
      keyPrefix: keyPrefix,
      cancelLabel: cancelLabel,
      mascot: mascot,
    ),
  );
  return result ?? false;
}

class _ConfirmPanel extends StatefulWidget {
  const _ConfirmPanel({
    required this.title,
    required this.body,
    required this.confirmLabel,
    required this.destructive,
    required this.icon,
    required this.keyPrefix,
    this.cancelLabel,
    this.mascot,
  });

  final String title;
  final String body;
  final String confirmLabel;
  final bool destructive;
  final IconData? icon;
  final String keyPrefix;

  /// Label of the secondary button; "Annulla" when null.
  final String? cancelLabel;

  /// Hikari's expression; destructive actions get "seria" by themselves.
  final HikariMood? mascot;

  @override
  State<_ConfirmPanel> createState() => _ConfirmPanelState();
}

class _ConfirmPanelState extends State<_ConfirmPanel> {
  bool _second = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final icon = widget.icon;
    final mood = amaterasuConfirmMood(
      enabled: amaterasuMascotEnabled,
      mascot: widget.mascot,
      destructive: widget.destructive,
    );
    void confirm() => widget.destructive && !_second
        ? setState(() => _second = true)
        : Navigator.pop(context, true);
    if (amaterasuLucienPopupsEnabled) {
      return amaterasuConfirmCard(
        context,
        mood: mood ?? HikariMood.neutra,
        title: widget.title,
        body: widget.body,
        second: _second,
        destructive: widget.destructive,
        keyPrefix: widget.keyPrefix,
        cancelLabel: widget.cancelLabel ?? l10n.uiCancel,
        confirmLabel: _second ? l10n.uiConfirmYes : widget.confirmLabel,
        onConfirm: confirm,
      );
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.lg,
        AmaterasuSpacing.sm,
        AmaterasuSpacing.lg,
        AmaterasuSpacing.lg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (mood != null && amaterasuHikariPopupsEnabled)
            // Step 6o: Hikari leans out of the top edge with her name.
            AmaterasuHikariHead(
              key: Key('${widget.keyPrefix}-hikari'),
              mood: mood,
            )
          else if (mood != null) ...[
            AmaterasuMascot(
              key: Key('${widget.keyPrefix}-hikari'),
              mood: mood,
              size: amaterasuPopupMascotSize,
            ),
            const SizedBox(height: AmaterasuSpacing.sm2),
          ] else if (icon != null) ...[
            Icon(
              icon,
              size: 28,
              color: widget.destructive
                  ? AmaterasuColors.error
                  : AmaterasuColors.accentBudget,
            ),
            const SizedBox(height: AmaterasuSpacing.sm2),
          ],
          Text(
            widget.title,
            style: const TextStyle(
              color: AmaterasuColors.textPrimary,
              fontSize: AmaterasuTextSize.legacy18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.sm),
          Text(
            _second ? l10n.uiConfirmAgain : widget.body,
            key: Key('${widget.keyPrefix}-body'),
            style: const TextStyle(
              color: AmaterasuColors.textSecondary,
              fontSize: AmaterasuTextSize.body,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.legacy20),
          Wrap(
            alignment: WrapAlignment.end,
            spacing: 8,
            runSpacing: 8,
            children: [
              AmaterasuButton.secondary(
                key: Key('${widget.keyPrefix}-cancel'),
                label: widget.cancelLabel ?? l10n.uiCancel,
                onPressed: () => Navigator.pop(context, false),
              ),
              AmaterasuButton(
                key: Key('${widget.keyPrefix}-ok'),
                kind: widget.destructive
                    ? AmaterasuButtonKind.destructive
                    : AmaterasuButtonKind.primary,
                label: _second ? l10n.uiConfirmYes : widget.confirmLabel,
                onPressed: confirm,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
