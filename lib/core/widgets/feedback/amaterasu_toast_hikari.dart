// Avviso breve con Hikari (passo 6q, amaterasuHikariToastEnabled): Hikari
// contenta sopra la card e una barra sottile che si svuota nel tempo
// dell'avviso (6 secondi). Con "Riduci animazioni" la barra resta ferma.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'amaterasu_toast.dart' show AmaterasuToastKind;

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';

/// False in the tests (test/flutter_test_config.dart): the bar stays still,
/// as with "Riduci animazioni", so waiting for the screen to settle does
/// not also wait for the toast to end.
bool amaterasuToastBarAnimation = true;

/// Giro 20 (punto 30): Hikari celebrates only a success.
HikariMood amaterasuToastMood(AmaterasuToastKind kind) =>
    !amaterasuModuliChiariEnabled
    ? HikariMoods.toast
    : switch (kind) {
        AmaterasuToastKind.success => HikariMoods.toast,
        AmaterasuToastKind.warning => HikariMoods.toastWarning,
        AmaterasuToastKind.info => HikariMoods.toastInfo,
      };

class AmaterasuToastHikari extends StatelessWidget {
  const AmaterasuToastHikari({
    super.key,
    required this.color,
    required this.duration,
    required this.child,
    this.mood = HikariMoods.toast,
  });

  /// Giro 20: celebrating only for a success.
  final HikariMood mood;

  final Color color;
  final Duration duration;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final still =
        MediaQuery.disableAnimationsOf(context) || !amaterasuToastBarAnimation;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: AmaterasuSpacing.sm),
          child: AmaterasuMascot(
            key: const Key('amaterasu-toast-hikari'),
            mood: mood,
            size: 72,
            inToast: true,
          ),
        ),
        child,
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 1, end: still ? 1 : 0),
          duration: still ? Duration.zero : duration,
          builder: (context, value, _) => LinearProgressIndicator(
            key: const Key('amaterasu-toast-bar'),
            value: value,
            minHeight: 3,
            color: color,
            backgroundColor: AmaterasuColors.surfaceWarm,
          ),
        ),
      ],
    );
  }
}
