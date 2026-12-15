// Scorciatoie da tastiera del computer (passo 5g): Ctrl+K (o Cmd+K) apre
// Cerca, N aggiunge nella sezione aperta. Esc chiude già popup e pannelli
// (comportamento di Flutter). N non scatta mentre si scrive in un campo né
// con un popup aperto sopra la pagina. Con [enabled] spento
// (amaterasuDesktopPointerEnabled) non registra nulla.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

class AmaterasuShortcuts extends StatefulWidget {
  const AmaterasuShortcuts({
    super.key,
    required this.child,
    this.onSearch,
    this.onAdd,
    this.enabled = amaterasuDesktopPointerEnabled,
  });

  final Widget child;
  final VoidCallback? onSearch;
  final VoidCallback? onAdd;
  final bool enabled;

  /// True when the key event is "N" (add) and nobody is typing.
  static bool isAdd(KeyEvent event) =>
      event is KeyDownEvent &&
      event.logicalKey == LogicalKeyboardKey.keyN &&
      !HardwareKeyboard.instance.isControlPressed &&
      !HardwareKeyboard.instance.isMetaPressed &&
      !HardwareKeyboard.instance.isAltPressed &&
      !typing;

  /// True while a text field has the focus.
  static bool get typing {
    final focus = FocusManager.instance.primaryFocus?.context;
    return focus != null &&
        (focus.widget is EditableText ||
            focus.findAncestorWidgetOfExactType<EditableText>() != null);
  }

  /// True when the key event is Ctrl+K or Cmd+K (search).
  static bool isSearch(KeyEvent event) =>
      event is KeyDownEvent &&
      event.logicalKey == LogicalKeyboardKey.keyK &&
      (HardwareKeyboard.instance.isControlPressed ||
          HardwareKeyboard.instance.isMetaPressed);

  @override
  State<AmaterasuShortcuts> createState() => _AmaterasuShortcutsState();
}

class _AmaterasuShortcutsState extends State<AmaterasuShortcuts> {
  @override
  void initState() {
    super.initState();
    if (widget.enabled) HardwareKeyboard.instance.addHandler(_onKey);
  }

  @override
  void dispose() {
    if (widget.enabled) HardwareKeyboard.instance.removeHandler(_onKey);
    super.dispose();
  }

  bool _onKey(KeyEvent event) {
    // Only the page on top (no popup or other page above it).
    if (!mounted || !_onTop) return false;
    final search = widget.onSearch;
    if (search != null && AmaterasuShortcuts.isSearch(event)) {
      search();
      return true;
    }
    final add = widget.onAdd;
    if (add != null && AmaterasuShortcuts.isAdd(event)) {
      add();
      return true;
    }
    return false;
  }

  /// No other page above this one and no popup holding the focus.
  bool get _onTop {
    if (ModalRoute.of(context)?.isCurrent == false) return false;
    final focus = FocusManager.instance.primaryFocus;
    return focus == null ||
        focus == FocusManager.instance.rootScope ||
        FocusScope.of(context).hasFocus;
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
