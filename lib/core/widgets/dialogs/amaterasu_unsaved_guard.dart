// Giro 20 (punto 3): la cornice comune dei moduli chiede prima di buttare
// via quello che si è scritto. Vale per Annulla, Esc, Indietro del browser
// e il tocco fuori; se non è cambiato niente si chiude subito. Usa l'avviso
// comune amaterasu_unsaved_changes_dialog.

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'amaterasu_unsaved_changes_dialog.dart';
import 'amaterasu_unsaved_scan.dart';

class AmaterasuUnsavedGuard extends StatefulWidget {
  const AmaterasuUnsavedGuard({
    super.key,
    required this.child,
    this.outside = false,
    this.onSave,
  });

  /// Save of the form for "Salva ed esci" (or set by the frame in build).
  final VoidCallback? onSave;

  final Widget child;

  /// [child] is a whole popup: a tap outside its box closes it too (also
  /// when the popup was opened with barrierDismissible false).
  final bool outside;

  /// Closes the form of [context] with false, asking first when something
  /// was written. Without a guard above it closes at once, as before.
  static Future<void> close(BuildContext context) async {
    final guard = context.findAncestorStateOfType<_GuardState>();
    if (guard == null || !amaterasuAvvisoModificheEnabled) {
      Navigator.pop(context, false);
      return;
    }
    await guard._close();
  }

  /// The Save of the form, for "Salva ed esci" (frames set it in build).
  static void saveWith(BuildContext context, VoidCallback onSave) =>
      context.findAncestorStateOfType<_GuardState>()?._save = onSave;

  @override
  State<AmaterasuUnsavedGuard> createState() => _GuardState();
}

class _GuardState extends State<AmaterasuUnsavedGuard> {
  final _first = <String, Object?>{};
  final _changed = <String>{};
  final _texts = <TextEditingController>{};
  VoidCallback? _save;
  bool _scanning = false;
  bool _asking = false;

  @override
  void initState() {
    super.initState();
    GestureBinding.instance.pointerRouter.addGlobalRoute(_onPointer);
    WidgetsBinding.instance.addPostFrameCallback((_) => _scan());
  }

  @override
  void dispose() {
    GestureBinding.instance.pointerRouter.removeGlobalRoute(_onPointer);
    for (final c in _texts) {
      try {
        c.removeListener(_scanSoon);
      } catch (_) {}
    }
    super.dispose();
  }

  void _onPointer(PointerEvent event) {
    if (event is PointerUpEvent) _scanSoon();
  }

  void _scanSoon() {
    if (_scanning || !mounted) return;
    _scanning = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scanning = false;
      _scan();
    });
    WidgetsBinding.instance.scheduleFrame();
  }

  void _scan() {
    if (!mounted) return;
    final now = amaterasuScanFields(
      context as Element,
      onText: (c) {
        if (_texts.add(c)) c.addListener(_scanSoon);
      },
    );
    for (final MapEntry(:key, :value) in now.entries) {
      if (!_first.containsKey(key)) {
        _first[key] = value;
      } else if (_first[key] == value) {
        _changed.remove(key);
      } else {
        _changed.add(key);
      }
    }
  }

  Future<void> _close() async {
    _scan();
    if (_changed.isEmpty) {
      Navigator.pop(context, false);
      return;
    }
    if (_asking) return;
    _asking = true;
    final action = await showAmaterasuUnsavedChangesDialog(context);
    _asking = false;
    if (!mounted) return;
    switch (action) {
      case AmaterasuUnsavedChangesAction.discard:
        Navigator.pop(context, false);
      case AmaterasuUnsavedChangesAction.saveAndExit:
        (_save ?? widget.onSave)?.call();
      case AmaterasuUnsavedChangesAction.cancel:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!amaterasuAvvisoModificheEnabled) return widget.child;
    return PopScope<Object?>(
      canPop: false,
      // Esc, the browser Back and a tap outside come here.
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _close();
      },
      // Esc (also in a popup opened with barrierDismissible false).
      child: Actions(
        actions: {
          DismissIntent: CallbackAction<DismissIntent>(
            onInvoke: (_) {
              _close();
              return null;
            },
          ),
        },
        child: _body(),
      ),
    );
  }

  Widget _body() => !widget.outside
      ? widget.child
      : Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                key: const Key('form-outside'),
                behavior: HitTestBehavior.opaque,
                onTap: _close,
              ),
            ),
            widget.child,
          ],
        );
}
