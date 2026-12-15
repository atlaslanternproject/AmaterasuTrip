// Test automatici dell'indirizzo nascosto in "Verifica email" (tavola
// VerificaEmail): solo la prima lettera e il dominio.

import 'package:amaterasutrip/features/auth/presentation/pages/verify_email_page.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('keeps the first letter and the domain', () {
    expect(maskedEmail('nadia@esempio.it'), 'n••••@esempio.it');
    expect(maskedEmail('senza-chiocciola'), 'senza-chiocciola');
    expect(maskedEmail(''), '');
  });
}
