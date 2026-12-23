// AmaterasuMascot: l'UNICO componente per mostrare Hikari. Si sceglie
// l'espressione (HikariMood) e la misura. Respira piano (3 px in 4 s),
// cambia espressione in dissolvenza (180 ms, dal punto d'appoggio in basso),
// resta ferma con "Riduci animazioni". Immagine caricata già ridotta.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import '../../../l10n/app_localizations.dart';
import 'hikari_mood.dart';

const double _breathPx = 3;
const Duration _fade = Duration(milliseconds: 180);
const Duration _breath = Duration(seconds: 4);

/// false = Hikari ferma come con "Riduci animazioni" (solo per i test).
bool amaterasuMascotAnimation = true;

/// Decisione 11: true mentre c'è la card "Senza rete" con la sua Hikari;
/// le altre Hikari si nascondono (al massimo una per schermata).
final amaterasuOfflineCardShown = ValueNotifier<bool>(false);

/// Blocco I: true mentre c'è un avviso breve con la sua Hikari; tutte le
/// altre Hikari (anche quella della card "Senza rete") si nascondono finché
/// l'avviso resta: al massimo una per schermata.
final amaterasuToastHikariShown = ValueNotifier<bool>(false);

/// Blocco J: true mentre c'è il suggerimento di Hikari in basso; le Hikari
/// della pagina si nascondono finché resta.
final amaterasuTipShown = ValueNotifier<bool>(false);

/// Blocco B: how many popups with Hikari are open; while one is, the
/// Hikari of the page hide.
final amaterasuPopupHikariCount = ValueNotifier<int>(0);

/// Whether a Hikari must hide because another one owns the screen.
bool amaterasuMascotHidden({
  bool inToast = false,
  bool keepOffline = false,
  bool inTip = false,
  bool inPopup = false,
}) {
  if (inPopup) return false;
  if (amaterasuPopupHikariCount.value > 0) return true;
  if (inToast) return false;
  if (amaterasuToastHikariShown.value) return true;
  if (keepOffline) return false;
  if (amaterasuOfflineCardShown.value) return true;
  return !inTip && amaterasuTipShown.value;
}

class AmaterasuMascot extends StatefulWidget {
  const AmaterasuMascot({
    super.key,
    this.mood = HikariMood.neutra,
    this.size = 96,
    this.keepOffline = false,
    this.inToast = false,
    this.inTip = false,
    this.inPopup = false,
  });

  final HikariMood mood;
  final double size;

  /// The Hikari of the "Senza rete" card (stays when the others hide).
  final bool keepOffline;

  /// The Hikari of a short notice (the only one while the notice stays).
  final bool inToast;

  /// The Hikari of the tip card.
  final bool inTip;

  /// The Hikari of a popup (blocco B): it stays, the page ones hide.
  final bool inPopup;

  @override
  State<AmaterasuMascot> createState() => _AmaterasuMascotState();
}

class _AmaterasuMascotState extends State<AmaterasuMascot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _breathC = AnimationController(
    vsync: this,
    duration: _breath,
  );
  bool _still = false;

  /// True when Hikari is not moving (for tests).
  @visibleForTesting
  bool get still => _still;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _still =
        MediaQuery.disableAnimationsOf(context) || !amaterasuMascotAnimation;
    if (_still) {
      _breathC.stop();
    } else if (!_breathC.isAnimating) {
      _breathC.repeat();
    }
  }

  @override
  void dispose() {
    _breathC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final px = (widget.size * MediaQuery.devicePixelRatioOf(context)).round();
    final image = AnimatedSwitcher(
      duration: _still ? Duration.zero : _fade,
      transitionBuilder: (child, a) => FadeTransition(
        opacity: a,
        child: ScaleTransition(
          scale: Tween(begin: 0.96, end: 1.0).animate(a),
          alignment: Alignment.bottomCenter,
          child: child,
        ),
      ),
      child: Image.asset(
        widget.mood.asset,
        key: ValueKey(widget.mood),
        cacheWidth: px,
        gaplessPlayback: true,
        fit: BoxFit.contain,
        errorBuilder: (_, _, _) => const SizedBox.shrink(),
      ),
    );
    final hikari = Semantics(
      image: true,
      // Without the texts (some tests) no label instead of an error.
      label: AppLocalizations.of(context)?.mascotLabel,
      child: ExcludeSemantics(
        child: RepaintBoundary(
          child: SizedBox.square(
            dimension: widget.size,
            child: AnimatedBuilder(
              animation: _breathC,
              builder: (context, child) {
                final t = _breathC.value;
                final b = Curves.easeInOut.transform(1 - (2 * t - 1).abs());
                // Step 6o: a light swelling from the bottom (about 2%)
                // instead of moving up and down.
                if (amaterasuHikariPopupsEnabled) {
                  return Transform.scale(
                    scaleX: 1,
                    scaleY: 1 + 0.02 * b,
                    alignment: Alignment.bottomCenter,
                    child: child,
                  );
                }
                return Transform.translate(
                  offset: Offset(0, -_breathPx * b),
                  child: child,
                );
              },
              child: image,
            ),
          ),
        ),
      ),
    );
    return ListenableBuilder(
      listenable: Listenable.merge([
        amaterasuOfflineCardShown,
        amaterasuToastHikariShown,
        amaterasuTipShown,
        amaterasuPopupHikariCount,
      ]),
      builder: (_, child) =>
          amaterasuMascotHidden(
            inToast: widget.inToast,
            inPopup: widget.inPopup,
            keepOffline: widget.keepOffline,
            inTip: widget.inTip,
          )
          ? const SizedBox.shrink()
          : child!,
      child: hikari,
    );
  }
}
