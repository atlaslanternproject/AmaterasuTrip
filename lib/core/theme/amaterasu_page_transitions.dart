// Passaggio tra le pagine senza due pagine sovrapposte (quinto giro, blocco
// D): la pagina coperta sparisce subito e la nuova entra in dissolvenza su
// fondo pulito. Con "Riduci animazioni" la nuova compare senza dissolvenza.

import 'package:flutter/material.dart';

class AmaterasuPageTransitions extends PageTransitionsBuilder {
  const AmaterasuPageTransitions();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    return AnimatedBuilder(
      animation: secondaryAnimation,
      // Covered by another page: not painted (its state is kept).
      builder: (context, page) =>
          Opacity(opacity: secondaryAnimation.value > 0 ? 0 : 1, child: page),
      child: still ? child : FadeTransition(opacity: animation, child: child),
    );
  }
}

/// The same transition on every platform.
const amaterasuPageTransitionsTheme = PageTransitionsTheme(
  builders: {
    TargetPlatform.android: AmaterasuPageTransitions(),
    TargetPlatform.iOS: AmaterasuPageTransitions(),
    TargetPlatform.linux: AmaterasuPageTransitions(),
    TargetPlatform.macOS: AmaterasuPageTransitions(),
    TargetPlatform.windows: AmaterasuPageTransitions(),
    TargetPlatform.fuchsia: AmaterasuPageTransitions(),
  },
);
