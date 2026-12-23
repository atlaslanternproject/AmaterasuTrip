// Card UNICA dei popup al centro (correzioni del 16/12, blocco B, tavole
// PopElimina e PopMessaggi): Hikari grande che esce dal bordo alto e
// respira, il suo fumetto con il nome, poi titolo serif, testo, contenuto e
// pulsanti affiancati al centro. La usano i popup comuni, i suggerimenti e
// i passi; Hikari dice solo testi scritti a mano in lib/l10n.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'amaterasu_popup_bubble.dart';

/// Size of Hikari above the popups (tavola: 132).
const double amaterasuPopupHikariSize = 132;

/// How much of Hikari overlaps the card (tavola: 18).
const double _overlap = 18;

class AmaterasuPopupCard extends StatelessWidget {
  const AmaterasuPopupCard({
    super.key,
    this.mood,
    this.line,
    this.title,
    this.message,
    this.content,
    this.actions = const [],
    this.padding = const EdgeInsets.all(AmaterasuSpacing.lg),
    this.keyPrefix = 'popup',
    this.shadow = true,
  });

  /// Hikari's expression; none when null.
  final HikariMood? mood;

  /// What Hikari says in her bubble (from lib/l10n).
  final String? line;
  final String? title;
  final String? message;
  final Widget? content;

  /// False on a plain page (Nuovo viaggio): no dark halo under the card.
  final bool shadow;
  final List<Widget> actions;
  final EdgeInsetsGeometry padding;
  final String keyPrefix;

  @override
  Widget build(BuildContext context) {
    final said = line;
    final head = title;
    final text = message;
    final card = Container(
      key: Key('$keyPrefix-card'),
      padding: padding,
      decoration: BoxDecoration(
        color: AmaterasuColors.surfaceSheet,
        borderRadius: BorderRadius.circular(AmaterasuRadius.lg),
        border: Border.all(color: AmaterasuColors.popupBorder),
        boxShadow: shadow
            ? const [
                BoxShadow(
                  color: AmaterasuColors.popupShadow,
                  blurRadius: 60,
                  offset: Offset(0, 24),
                ),
              ]
            : null,
      ),
      // Tiles and buttons inside paint their ink on the card.
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Giro 2: the title starts under the part of Hikari that
            // enters the card.
            if (amaterasuRitocchiEnabled && mood != null)
              const SizedBox(height: _overlap + AmaterasuSpacing.sm),
            if (said != null) ...[
              AmaterasuPopupBubble(key: Key('$keyPrefix-line'), text: said),
              const SizedBox(height: AmaterasuSpacing.sm2),
            ],
            if (head != null) ...[
              Text(
                head,
                key: Key('$keyPrefix-title'),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AmaterasuColors.textPrimary,
                  fontFamily: AmaterasuFonts.title,
                  fontSize: AmaterasuTextSize.number,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AmaterasuSpacing.sm),
            ],
            if (text != null) ...[
              Text(
                text,
                key: Key('$keyPrefix-body'),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AmaterasuColors.textSecondary,
                  fontSize: AmaterasuTextSize.body,
                ),
              ),
              const SizedBox(height: AmaterasuSpacing.sm),
            ],
            ?content,
            if (actions.isNotEmpty) ...[
              const SizedBox(height: AmaterasuSpacing.sm2),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: AmaterasuSpacing.sm,
                runSpacing: AmaterasuSpacing.sm,
                children: actions,
              ),
            ],
          ],
        ),
      ),
    );
    final face = mood;
    if (face == null) return card;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Padding(
          padding: const EdgeInsets.only(
            top: amaterasuPopupHikariSize - _overlap,
          ),
          child: card,
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Center(
            child: _PopupHikari(key: Key('$keyPrefix-hikari'), mood: face),
          ),
        ),
      ],
    );
  }
}

/// Hikari of the popup: while it is on screen the page ones hide.
class _PopupHikari extends StatefulWidget {
  const _PopupHikari({super.key, required this.mood});

  final HikariMood mood;

  @override
  State<_PopupHikari> createState() => _PopupHikariState();
}

class _PopupHikariState extends State<_PopupHikari> {
  bool _counted = false;

  @override
  void initState() {
    super.initState();
    // After the frame: the page Hikari are rebuilt outside this build.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _counted = true;
      amaterasuPopupHikariCount.value++;
    });
  }

  @override
  void dispose() {
    // After the frame too: a popup removed during a rebuild (the welcome
    // tour) must not rebuild the page Hikari while the tree is locked.
    if (_counted) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => amaterasuPopupHikariCount.value--,
      );
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AmaterasuMascot(
    mood: widget.mood,
    size: amaterasuPopupHikariSize,
    inPopup: true,
  );
}
