// Suggerimento di Hikari mostrato una volta sola: Hikari "pensa" con il
// fumetto e "Ho capito". Compare solo con l'interruttore della mascotte
// acceso e i suggerimenti attivi in Impostazioni > Aspetto.

import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../config/amaterasu_flags.dart';
import '../../theme/amaterasu_spacing.dart';
import 'amaterasu_mascot.dart';
import 'amaterasu_speech_bubble.dart';
import 'hikari_mood.dart';
import 'hikari_tips_store.dart';

class HikariTip extends StatefulWidget {
  const HikariTip({super.key, required this.id, required this.text});

  /// Stable id: never change it, or the tip shows again.
  final String id;

  /// From lib/l10n, written by hand.
  final String text;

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
          if (mounted && show) setState(() => _show = true);
        })
        .catchError((_) {});
  }

  Future<void> _dismiss() async {
    setState(() => _show = false);
    await HikariTipsStore.markSeen(widget.id);
  }

  @override
  Widget build(BuildContext context) {
    if (!_show) return const SizedBox.shrink();
    return Padding(
      key: Key('hikari-tip-${widget.id}'),
      padding: const EdgeInsets.only(bottom: AmaterasuSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const AmaterasuMascot(mood: HikariMoods.tip, size: 56),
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
  }
}
