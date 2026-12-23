// Giro di benvenuto (quinto giro, scelta 1, amaterasuGiroBenvenutoEnabled):
// alla prima apertura dopo l'accesso, 5 schermate con Hikari nel popup
// comune (Avanti, Salta). Si vede una volta sola su questo dispositivo e
// prende il posto dei suggerimenti su ogni pagina. Testi in lib/l10n.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_popup_card.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_popup_queue.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

import 'hikari_mood.dart';

const _seenKey = 'amaterasu.welcomeTourSeen';

/// The steps: Hikari's mood, title and text.
List<(HikariMood, String, String)> hikariWelcomeSteps(AppLocalizations l) => [
  (HikariMood.saluta, l.welcomeTitle1, l.welcomeBody1),
  (HikariMood.indica, l.welcomeTitle2, l.welcomeBody2),
  (HikariMood.pensa, l.welcomeTitle3, l.welcomeBody3),
  (HikariMood.pronta, l.welcomeTitle4, l.welcomeBody4),
  (HikariMood.festeggia, l.welcomeTitle5, l.welcomeBody5),
];

class HikariWelcomeTour extends StatefulWidget {
  const HikariWelcomeTour({super.key});

  @override
  State<HikariWelcomeTour> createState() => _HikariWelcomeTourState();
}

class _HikariWelcomeTourState extends State<HikariWelcomeTour> {
  bool _show = false;
  int _step = 0;

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance()
        .then((prefs) {
          if (mounted && prefs.getBool(_seenKey) != true) {
            if (!amaterasuPopupBarraEnabled) {
              setState(() => _show = true);
            } else {
              // Giro 11 (B1): first in the queue of the popups that open
              // by themselves; the others wait until it closes.
              AmaterasuPopupQueue.run(() {
                if (mounted) setState(() => _show = true);
                return _closed.future;
              }, afterWelcome: false);
            }
          }
          AmaterasuPopupQueue.welcomeDecided();
        })
        .catchError((_) {
          AmaterasuPopupQueue.welcomeDecided();
        });
  }

  final _closed = Completer<void>();

  @override
  void dispose() {
    if (!_closed.isCompleted) _closed.complete();
    super.dispose();
  }

  Future<void> _close() async {
    setState(() => _show = false);
    if (!_closed.isCompleted) _closed.complete();
    await (await SharedPreferences.getInstance()).setBool(_seenKey, true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    if (!_show || l10n == null) return const SizedBox.shrink();
    final steps = hikariWelcomeSteps(l10n);
    final (mood, title, body) = steps[_step];
    final last = _step == steps.length - 1;
    return Material(
      type: MaterialType.transparency,
      child: Stack(
        key: const Key('welcome-tour'),
        children: [
          const ModalBarrier(
            color: AmaterasuColors.popupVeil,
            dismissible: false,
          ),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AmaterasuSpacing.lg),
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AmaterasuLayout.popupMaxWidth,
                ),
                child: AmaterasuPopupCard(
                  keyPrefix: 'welcome',
                  mood: mood,
                  title: title,
                  message: body,
                  content: Text(
                    key: ValueKey('welcome-step-$_step'),
                    l10n.welcomeStep(_step + 1, steps.length),
                    style: const TextStyle(color: AmaterasuColors.textMuted),
                  ),
                  actions: [
                    if (!last)
                      AmaterasuButton.secondary(
                        key: const Key('welcome-skip'),
                        label: l10n.welcomeSkip,
                        onPressed: _close,
                      ),
                    AmaterasuButton.primary(
                      key: const Key('welcome-next'),
                      label: last ? l10n.welcomeStart : l10n.welcomeNext,
                      onPressed: last ? _close : () => setState(() => _step++),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The tour only after signing in (never over the sign-in page).
class HikariWelcomeGate extends StatelessWidget {
  const HikariWelcomeGate({super.key, required this.signedIn});

  final Stream<bool> signedIn;

  @override
  Widget build(BuildContext context) => StreamBuilder<bool>(
    stream: signedIn,
    builder: (context, snap) =>
        snap.data == true ? const HikariWelcomeTour() : const SizedBox.shrink(),
  );
}
