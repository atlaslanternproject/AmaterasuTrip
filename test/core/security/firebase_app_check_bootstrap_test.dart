// Test della chiave del sito di App Check (1.119.1): senza la variabile
// d'ambiente si usa la costante pubblica; con la variabile vince lei.

import 'package:amaterasutrip/core/security/firebase_app_check_bootstrap.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('without the build variable the constant is used', () {
    expect(
      AmaterasuAppCheckBootstrap.resolveSiteKey(''),
      AmaterasuAppCheckBootstrap.siteKey,
    );
    expect(
      AmaterasuAppCheckBootstrap.resolveSiteKey('   '),
      AmaterasuAppCheckBootstrap.siteKey,
    );
    expect(AmaterasuAppCheckBootstrap.siteKey, isNotEmpty);
  });

  test('the build variable wins when present', () {
    expect(AmaterasuAppCheckBootstrap.resolveSiteKey(' abc '), 'abc');
  });
}
