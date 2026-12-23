// Guardiano della scala degli spazi (correzioni del 16/12, blocco A): negli
// spazi (EdgeInsets e SizedBox con la sola altezza o larghezza) niente
// numeri scritti a mano fuori da lib/core/theme; si usa AmaterasuSpacing
// (4/8/12/16/24/32/48, o un legacyN che col tema nuovo va al più vicino).

import 'package:flutter_test/flutter_test.dart';

import 'guardian_scan.dart';

/// A number that is a whole argument (not part of a sum), other than 0.
final _number = RegExp(r'(?<=[(,:?]\s*)(\d+(?:\.\d+)?)(?=\s*(?:[,)]|\s:))');
final _insets = RegExp(
  r'EdgeInsets(?:Directional)?\.(?:all|symmetric|only|fromLTRB|fromSTEB)'
  r'\(([^()]*)\)',
);
final _gap = RegExp(r'SizedBox\(\s*(?:height|width):\s*([0-9.]+)\s*,?\s*\)');
final _zero = RegExp(r'^0(\.0)?$');

bool _handWritten(String source) {
  for (final m in _insets.allMatches(source)) {
    for (final n in _number.allMatches(m.group(0)!)) {
      if (!_zero.hasMatch(n.group(1)!)) return true;
    }
  }
  return _gap.allMatches(source).any((m) => !_zero.hasMatch(m.group(1)!));
}

void main() {
  test('spazi solo da AmaterasuSpacing', () {
    final result = guardianCheck(
      (file) => _handWritten(file.source),
      exceptions: const [],
      allowedPrefixes: const ['lib/core/theme/'],
    );
    expect(
      result.offenders,
      isEmpty,
      reason: 'Usa AmaterasuSpacing invece dei numeri negli spazi.',
    );
  });

  test('il controllo riconosce i numeri a mano', () {
    expect(_handWritten('EdgeInsets.all(10)'), isTrue);
    expect(_handWritten('EdgeInsets.only(left: 0)'), isFalse);
    expect(_handWritten('EdgeInsets.all(AmaterasuSpacing.md)'), isFalse);
    expect(_handWritten('EdgeInsets.only(bottom: n - 1 ? 0 : x)'), isFalse);
    expect(_handWritten('SizedBox(height: 12)'), isTrue);
    expect(_handWritten('SizedBox(width: 22, height: 22)'), isFalse);
  });
}
