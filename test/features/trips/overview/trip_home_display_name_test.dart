// Test del nome mostrato nelle scadenze (sesto giro, blocco F): un nome
// tutto in maiuscolo si legge con le iniziali maiuscole, le sigle di due
// lettere restano, gli altri nomi e l'interruttore spento non cambiano.

import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_display_name.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('all caps names are softened only when on', () {
    expect(
      tripHomeDisplayName('HOTEL NIKKO HIMEJI', soften: true),
      'Hotel Nikko Himeji',
    );
    expect(tripHomeDisplayName('JR PASS', soften: true), 'JR Pass');
    expect(
      tripHomeDisplayName('Tobu Hotel Levant', soften: true),
      'Tobu Hotel Levant',
    );
    expect(tripHomeDisplayName('東京', soften: true), '東京');
    expect(tripHomeDisplayName('HOTEL NIKKO', soften: false), 'HOTEL NIKKO');
  });
}
