// Test del nome mostrato (settimo giro, blocco E): un nome tutto in
// MAIUSCOLO si legge con le iniziali maiuscole, le sigle di 2 lettere
// restano, i nomi già scritti bene e quelli senza lettere non cambiano.

import 'package:amaterasutrip/core/format/amaterasu_display_name.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('all caps becomes initials, short acronyms stay', () {
    expect(
      amaterasuDisplayName('HOTEL NIKKO HIMEJI', soften: true),
      'Hotel Nikko Himeji',
    );
    expect(amaterasuDisplayName('JR KYOTO', soften: true), 'JR Kyoto');
  });

  test('mixed case, no letters or switched off: unchanged', () {
    expect(
      amaterasuDisplayName('Ryokan Sawanoya', soften: true),
      'Ryokan Sawanoya',
    );
    expect(amaterasuDisplayName('123', soften: true), '123');
    expect(
      amaterasuDisplayName('HOTEL GRACERY', soften: false),
      'HOTEL GRACERY',
    );
  });

  test('mixed: long words in capitals soften, short codes stay', () {
    expect(
      amaterasuDisplayName(
        'HUNTERS BAR in Akihabara TOKYO',
        soften: true,
        mixed: true,
      ),
      'Hunters BAR in Akihabara Tokyo',
    );
    expect(
      amaterasuDisplayName('Volo JAL', soften: true, mixed: true),
      'Volo JAL',
    );
  });
}
