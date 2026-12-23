// Test della forza della password (blocco G): vuota, debole, media, forte.

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/widgets/inputs/amaterasu_password_strength.dart';

void main() {
  test('forza', () {
    expect(amaterasuPasswordStrength(''), 0);
    expect(amaterasuPasswordStrength('abc'), 1);
    expect(amaterasuPasswordStrength('abcdefg1'), 2);
    expect(amaterasuPasswordStrength('Kyoto2027!x'), 3);
  });
}
