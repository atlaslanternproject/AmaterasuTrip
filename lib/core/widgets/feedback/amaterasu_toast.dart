// Avviso breve unico dell'app (successo, informazione, avviso): piccola
// card al CENTRO dello schermo, mai in basso (decisione dell'11/12/2026).
// Resta 6 secondi e si chiude prima con un tocco, anche fuori dalla card.
// Giro 11 (F6): senza pulsante il tocco, anche sulla card, chiude l'avviso
// e arriva lo stesso alla pagina sotto (non blocca più quel punto).
// Gli errori non sono avvisi brevi: usano il popup di errore. Blocco I:
// mentre l'avviso con Hikari resta, le altre Hikari si nascondono.

import 'package:amaterasutrip/core/accessibility/amaterasu_accessibility.dart';

import 'package:flutter/material.dart';

import '../../theme/amaterasu_colors.dart';
import '../../theme/amaterasu_radius.dart';
import '../../theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/feedback/amaterasu_toast_hikari.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/widgets/feedback/amaterasu_overlay_below.dart';
import 'package:amaterasutrip/core/widgets/feedback/amaterasu_toast_timer.dart';

enum AmaterasuToastKind { success, info, warning }

/// How long a toast stays.
const Duration amaterasuToastDuration = Duration(seconds: 6);

OverlayEntry? _current;
VoidCallback? _closeCurrent;

/// Shows [message] in the middle of the screen; replaces the previous one.
void showAmaterasuToast(
  BuildContext context,
  String message, {
  AmaterasuToastKind kind = AmaterasuToastKind.info,
  Duration duration = amaterasuToastDuration,
  String? actionLabel,
  VoidCallback? onAction,
}) {
  final overlay =
      Overlay.maybeOf(context, rootOverlay: true) ??
      amaterasuOverlayBelow(context);
  if (overlay == null) return;
  hideAmaterasuToast();
  // Blocco G: "Avvisi più lunghi" (10 s) per la durata normale.
  if (amaterasuSettingsV2Enabled && duration == amaterasuToastDuration) {
    duration = AmaterasuAccessibility.toastDuration(duration);
  }
  late final OverlayEntry entry;
  // Once only: a tap and the end of the time may both ask to close it.
  var closed = false;
  void close() {
    if (closed) return;
    closed = true;
    if (_current == entry) {
      _current = null;
      amaterasuToastHikariShown.value = false;
    }
    if (entry.mounted) entry.remove();
  }

  entry = OverlayEntry(
    builder: (_) => AmaterasuToastTimer(
      duration: duration,
      onDone: close,
      child: _ToastLayer(
        message: message,
        kind: kind,
        onClose: close,
        duration: duration,
        actionLabel: actionLabel,
        onAction: onAction == null
            ? null
            : () {
                close();
                onAction();
              },
      ),
    ),
  );
  _current = entry;
  _closeCurrent = close;
  amaterasuToastHikariShown.value = amaterasuHikariToastEnabled;
  overlay.insert(entry);
}

/// Closes the toast on screen, if any.
void hideAmaterasuToast() {
  final close = _closeCurrent;
  _closeCurrent = null;
  _current = null;
  amaterasuToastHikariShown.value = false;
  close?.call();
}

class _ToastLayer extends StatelessWidget {
  const _ToastLayer({
    required this.message,
    required this.kind,
    required this.onClose,
    required this.duration,
    this.actionLabel,
    this.onAction,
  });

  final String? actionLabel;
  final VoidCallback? onAction;

  final Duration duration;
  final String message;
  final AmaterasuToastKind kind;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (kind) {
      AmaterasuToastKind.success => (
        Icons.check_circle_rounded,
        AmaterasuColors.success,
      ),
      AmaterasuToastKind.info => (
        Icons.info_outline_rounded,
        AmaterasuColors.accentGold,
      ),
      AmaterasuToastKind.warning => (
        Icons.warning_amber_rounded,
        AmaterasuColors.accentAmber,
      ),
    };
    return Stack(
      children: [
        Positioned.fill(
          // F6: a Listener does not compete for the tap, so the page below
          // gets it too; the toast only closes.
          child: amaterasuUltimiSeiEnabled && onAction == null
              ? Listener(
                  behavior: HitTestBehavior.translucent,
                  onPointerDown: (_) => onClose(),
                )
              : GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: onClose,
                ),
        ),
        Center(
          child: IgnorePointer(
            ignoring: amaterasuUltimiSeiEnabled && onAction == null,
            child: Semantics(
              liveRegion: true,
              child: GestureDetector(
                onTap: onClose,
                child: Material(
                  key: const Key('amaterasu-toast'),
                  color: AmaterasuColors.surfaceCard,
                  // With the coloured border the radius comes from the shape:
                  // Flutter does not allow both (lancio 2.0.0).
                  borderRadius: amaterasuHikariToastEnabled
                      ? null
                      : BorderRadius.circular(AmaterasuRadius.md2),
                  elevation: 8,
                  // Step 6q: coloured border, Hikari above, a bar that empties.
                  shape: amaterasuHikariToastEnabled
                      ? RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            AmaterasuRadius.md2,
                          ),
                          side: BorderSide(color: color),
                        )
                      : null,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: AmaterasuLayout.toastMaxWidth,
                    ),
                    child: amaterasuHikariToastEnabled
                        ? AmaterasuToastHikari(
                            mood: amaterasuToastMood(kind),
                            color: color,
                            duration: duration,
                            child: _content(icon, color),
                          )
                        : _content(icon, color),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _content(IconData icon, Color color) => Padding(
    padding: const EdgeInsets.all(AmaterasuSpacing.md),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color),
        const SizedBox(width: AmaterasuSpacing.sm2),
        Flexible(
          child: Text(
            message,
            style: const TextStyle(
              color: AmaterasuColors.textPrimary,
              fontSize: AmaterasuTextSize.body,
            ),
          ),
        ),
        if (actionLabel != null && onAction != null)
          TextButton(
            key: const Key('amaterasu-toast-action'),
            onPressed: onAction,
            child: Text(actionLabel!),
          ),
      ],
    ),
  );
}
