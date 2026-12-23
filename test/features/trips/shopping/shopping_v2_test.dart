// Shopping del sesto giro (G13): link uguali una volta sola, siti uguali
// distinti con un numero, e il conto "4 × 28,47 € = " solo quando la spesa
// è un multiplo intero del prezzo nella stessa valuta.

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_expense_widgets.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_labels.dart';

void main() {
  test('link uguali una volta sola', () {
    final links = TripSectionLabels.uniqueLinks([
      'https://www.amazon.it/',
      'http://amazon.it',
      'https://www.amazon.it/dp/B01',
      '  ',
    ], 'Apri');
    // The same address once (http/https, www and the final / do not count).
    // Nono giro, blocco G: same site twice, the page tells them apart.
    expect(
      links.map((l) => l.$1),
      amaterasuLinkPaginaEnabled
          ? ['amazon.it', 'amazon.it · B01']
          : ['www.amazon.it', 'www.amazon.it (2)'],
    );
    expect(links.last.$2, 'https://www.amazon.it/dp/B01');
  });

  test('il conto per pezzi o persone', () {
    expect(tripSectionTimesText(11388, 2847, true, 'EUR'), startsWith('4 × '));
    expect(tripSectionTimesText(11388, 2847, true, 'EUR'), endsWith(' = '));
    expect(tripSectionTimesText(2847, 2847, true, 'EUR'), '');
    expect(tripSectionTimesText(11000, 2847, true, 'EUR'), '');
    expect(tripSectionTimesText(11388, 2847, false, 'EUR'), '');
    expect(tripSectionTimesText(11388, null, true, 'EUR'), '');
  });
}
