// Giro 20 (punto 3): legge i valori dei campi di un modulo (testi, caselle,
// interruttori, scelte, date e file in attesa) per capire se qualcosa è
// cambiato dall'apertura. Ogni campo ha un nome fatto dalle chiavi sopra di
// lui, così i passi diversi non si confondono.

import 'package:flutter/material.dart';

/// A value of a form that is not a field of Flutter (a chosen day, files
/// waiting for Save): the unsaved guard compares it like a field.
class AmaterasuGuardValue extends StatelessWidget {
  const AmaterasuGuardValue({super.key, required this.value, this.child});

  final Object? value;
  final Widget? child;

  @override
  Widget build(BuildContext context) => child ?? const SizedBox.shrink();
}

/// The values of the fields under [root], by a name made of the keys
/// above each field, its type and its place among the same type.
Map<String, Object?> amaterasuScanFields(
  Element root, {
  void Function(TextEditingController controller)? onText,
}) {
  final found = <String, Object?>{};
  final counts = <String, int>{};
  void visit(Element element, String scope) {
    final widget = element.widget;
    final key = widget.key;
    var here = scope;
    if (key is ValueKey || key is ObjectKey) here = '$scope/$key';
    final value = _valueOf(widget, onText);
    if (value != _none) {
      final base = '$here/${widget.runtimeType}';
      final n = counts[base] = (counts[base] ?? -1) + 1;
      found['$base#$n'] = value;
    }
    element.visitChildren((child) => visit(child, here));
  }

  root.visitChildren((child) => visit(child, ''));
  return found;
}

const Object _none = Object();

Object? _valueOf(
  Widget widget,
  void Function(TextEditingController controller)? onText,
) {
  return switch (widget) {
    EditableText(:final controller) => () {
      onText?.call(controller);
      return controller.text;
    }(),
    AmaterasuGuardValue(:final value) => value,
    Checkbox(:final value) => value,
    Switch(:final value) => value,
    Slider(:final value) => value,
    ChoiceChip(:final selected) => selected,
    FilterChip(:final selected) => selected,
    SegmentedButton(:final selected) => selected.map((e) => '$e').join(','),
    DropdownButton(:final value) => '$value',
    _ => _none,
  };
}
