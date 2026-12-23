// Riquadro di errore comune sopra la mappa (quinto giro, blocco H): se lo
// script di Google Maps non si carica (con Riprova) o se Google rifiuta la
// chiave per questo indirizzo, al posto della mappa grigia di Google.
// Controlla il rifiuto ogni secondo per i primi 30 secondi, poi smette.
// Ottavo giro, blocco B: con qualsiasi errore, sempre Hikari e un testo solo.

import 'dart:async';

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/feedback/amaterasu_error_box.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

import 'google_maps_loader.dart';

class AmaterasuMapProblem extends StatefulWidget {
  const AmaterasuMapProblem({super.key, this.authFailed, this.retry});

  /// For tests: replaces the check of the refused key.
  final bool Function()? authFailed;

  /// For tests: replaces loading the script again.
  final Future<void> Function()? retry;

  @override
  State<AmaterasuMapProblem> createState() => _AmaterasuMapProblemState();
}

class _AmaterasuMapProblemState extends State<AmaterasuMapProblem> {
  Timer? _timer;
  bool _refused = false;

  bool get _on => amaterasuKitPaginaEnabled || amaterasuMappaRipiegoEnabled;

  bool _check() => (widget.authFailed ?? () => googleMapsAuthFailed)();

  @override
  void initState() {
    super.initState();
    if (!_on) return;
    _refused = _check();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_check()) {
        setState(() => _refused = true);
        t.cancel();
      } else if (t.tick >= 30) {
        t.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Widget _box(String message, String code, {VoidCallback? onRetry}) =>
      ColoredBox(
        key: Key('map-problem-$code'),
        color: AmaterasuColors.page,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AmaterasuSpacing.lg),
            child: AmaterasuErrorBox(
              message: amaterasuMappaRipiegoEnabled
                  ? AppLocalizations.of(context)!.mapProblemHikariV2
                  : message,
              code: code,
              onRetry: onRetry,
              hikari: amaterasuMappaRipiegoEnabled,
              codeClosed: amaterasuMappaRipiegoEnabled,
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    if (!_on) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    if (_refused) return _box(l10n.mapProblemKey, 'maps-auth');
    return ValueListenableBuilder<String?>(
      valueListenable: googleMapsProblem,
      builder: (context, problem, _) => problem == null
          ? const SizedBox.shrink()
          : _box(
              l10n.mapProblemLoad,
              problem,
              onRetry: () =>
                  (widget.retry ?? initializeGoogleMaps)().catchError((_) {}),
            ),
    );
  }
}
