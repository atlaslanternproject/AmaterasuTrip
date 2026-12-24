// Giro 14, punto 2: un tema "di serie" di Flutter (ThemeData.dark() e
// simili) fuori da core/theme porta i colori viola di Flutter nei popup
// aperti da lì. Si parte sempre da Theme.of(context).

import 'package:flutter_test/flutter_test.dart';

import 'guardian_scan.dart';

void main() {
  test('niente ThemeData.dark()/light() fuori da core/theme', () {
    final result = guardianCheck(
      (f) => RegExp(r'ThemeData\.(dark|light)\(').hasMatch(f.source),
      exceptions: const [],
      allowedPrefixes: const ['lib/core/theme/'],
    );
    expect(result.offenders, isEmpty);
  });
}
