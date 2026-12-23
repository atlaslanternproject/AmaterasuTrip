// Suggerimento di Hikari mostrato una volta sola: Hikari "pensa" con il
// fumetto e "Ho capito". Compare solo con l'interruttore della mascotte
// acceso e i suggerimenti attivi in Impostazioni > Aspetto. Blocco J: con
// [framed] sta in una card (in basso, sopra la pagina); mentre si vede, le
// altre Hikari della pagina si nascondono. Blocco B: con [popup] e
// amaterasuLucienPopupsEnabled è un popup al centro (card comune).

import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../config/amaterasu_flags.dart';
import '../../theme/amaterasu_spacing.dart';
import '../../theme/amaterasu_colors.dart';
import '../../theme/amaterasu_layout.dart';
import '../buttons/amaterasu_button.dart';
import '../cards/amaterasu_card_surface.dart';
import '../dialogs/amaterasu_popup_card.dart';
import 'amaterasu_mascot.dart';
import 'amaterasu_speech_bubble.dart';
import 'hikari_mood.dart';
import 'hikari_tips_store.dart';

class HikariTip extends StatefulWidget {
  const HikariTip({
    super.key,
    required this.id,
    required this.text,
    this.framed = false,
    this.popup = false,
  });

  /// Stable id: never change it, or the tip shows again.
  final String id;

  /// From lib/l10n, written by hand.
  final String text;

  /// In a card of its own (the tip of the open page).
  final bool framed;

  /// In the centre of the screen, over a veil (the tip of the open page).
  final bool popup;

  @override
  State<HikariTip> createState() => _HikariTipState();
}

class _HikariTipState extends State<HikariTip> {
  bool _show = false;

  @override
  void initState() {
    super.initState();
    if (!amaterasuMascotEnabled) return;
    HikariTipsStore.shouldShow(widget.id)
        .then((show) {
          if (mounted && show) {
            setState(() => _show = true);
            amaterasuTipShown.value = true;
          }
        })
        .catchError((_) {});
  }

  @override
  void dispose() {
    if (_show) amaterasuTipShown.value = false;
    super.dispose();
  }

  Future<void> _dismiss() async {
    setState(() => _show = false);
    amaterasuTipShown.value = false;
    await HikariTipsStore.markSeen(widget.id);
  }

  @override
  Widget build(BuildContext context) {
    if (!_show) return const SizedBox.shrink();
    if (widget.popup && amaterasuLucienPopupsEnabled) return _popup(context);
    final tip = Padding(
      key: Key('hikari-tip-${widget.id}'),
      padding: const EdgeInsets.only(bottom: AmaterasuSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const AmaterasuMascot(mood: HikariMoods.tip, size: 56, inTip: true),
          const SizedBox(width: AmaterasuSpacing.sm),
          Expanded(
            child: AmaterasuSpeechBubble(
              text: widget.text,
              actions: [
                TextButton(
                  key: Key('hikari-tip-ok-${widget.id}'),
                  onPressed: _dismiss,
                  child: Text(AppLocalizations.of(context)!.mascotTipOk),
                ),
              ],
            ),
          ),
        ],
      ),
    );
    if (!widget.framed) return tip;
    return AmaterasuCardSurface(
      today: AmaterasuCardLook.common(),
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.sm2,
        AmaterasuSpacing.sm2,
        AmaterasuSpacing.sm2,
        0,
      ),
      child: tip,
    );
  }

  Widget _popup(BuildContext context) => Stack(
    key: Key('hikari-tip-${widget.id}'),
    children: [
      const ModalBarrier(color: AmaterasuColors.popupVeil, dismissible: false),
      Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AmaterasuSpacing.lg),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AmaterasuLayout.popupMaxWidth,
            ),
            child: AmaterasuPopupCard(
              keyPrefix: 'hikari-tip',
              mood: HikariMoods.tip,
              line: widget.text,
              actions: [
                AmaterasuButton.primary(
                  key: Key('hikari-tip-ok-${widget.id}'),
                  label: AppLocalizations.of(context)!.mascotTipOk,
                  onPressed: _dismiss,
                ),
              ],
            ),
          ),
        ),
      ),
    ],
  );
}
