// Giro 20 (punti 14 e 16): un collegamento "aggiungi" (Al volo > Posto
// trovato ora, Aggiungi il primo alloggio, Mappa vuota > Aggiungi un posto)
// porta alla pagina con ?add=1 e la pagina apre subito il suo "Nuovo",
// una volta sola. Senza go_router (alcuni test) non fa niente.

import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

/// [path] that opens its "Nuovo" right away.
String amaterasuAddRoute(String path) =>
    amaterasuApriNuovoEnabled ? '$path?add=1' : path;

class AmaterasuAutoAdd extends StatefulWidget {
  const AmaterasuAutoAdd({super.key, required this.onAdd, required this.child});

  /// Null while the page cannot add yet (loading, Solo lettura).
  final VoidCallback? onAdd;
  final Widget child;

  @override
  State<AmaterasuAutoAdd> createState() => _AmaterasuAutoAddState();
}

class _AmaterasuAutoAddState extends State<AmaterasuAutoAdd> {
  bool _done = false;

  void _check() {
    final add = widget.onAdd;
    if (_done || add == null) return;
    final router = GoRouter.maybeOf(context);
    final uri = router?.routerDelegate.currentConfiguration.uri;
    if (uri == null || uri.queryParameters['add'] != '1') return;
    _done = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) add();
    });
  }

  @override
  Widget build(BuildContext context) {
    _check();
    return widget.child;
  }
}
