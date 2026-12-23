// Test dei formattatori comuni (quinto giro, blocco C): date "ven 13 ago",
// anno solo se diverso, periodi, soldi con i decimali solo se servono,
// fuso senza "UTC" e viaggiatori sempre nello stesso ordine.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:amaterasutrip/core/format/amaterasu_format.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/transport/widgets/trip_transport_labels.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('it');
    await initializeDateFormatting('en');
  });
  final now = DateTime(2027, 1, 5);

  test('date', () {
    expect(
      amaterasuFormatData(DateTime(2027, 8, 13), 'it', now: now),
      'ven 13 ago',
    );
    expect(
      amaterasuFormatData(DateTime(2028, 8, 13), 'it', now: now),
      '13 ago 2028',
    );
    expect(
      amaterasuFormatData(DateTime(2027, 8, 13), 'en-US', now: now),
      'Fri 13 Aug',
    );
  });

  test('periodi', () {
    expect(
      amaterasuFormatPeriodo(
        DateTime(2027, 8, 13),
        DateTime(2027, 8, 26),
        'it',
        now: now,
      ),
      '13 – 26 ago',
    );
    expect(
      amaterasuFormatPeriodo(
        DateTime(2027, 8, 28),
        DateTime(2027, 9, 3),
        'it',
        now: now,
      ),
      '28 ago – 3 set',
    );
    expect(
      amaterasuFormatPeriodo(
        DateTime(2027, 12, 28),
        DateTime(2028, 1, 3),
        'it',
        now: now,
      ),
      '28 dic 2027 – 3 gen 2028',
    );
  });

  test('soldi', () {
    // Lancio 2.0.0: with the 2.0.0 interface the space before the symbol
    // never breaks (ottavo giro, blocco E).
    final s = amaterasuCardStretteEnabled ? ' ' : ' ';
    expect(amaterasuFormatSoldi(1639922, 'JPY'), '1.639.922$s¥');
    expect(amaterasuFormatSoldi(612000, 'EUR'), '6.120$s€');
    expect(amaterasuFormatSoldi(1250, 'EUR'), '12,50$s€');
    expect(amaterasuFormatSoldi(-500, 'USD'), '-5$s\$');
    expect(amaterasuFormatSoldi(1000, 'CHF'), '10${s}CHF');
    expect(
      amaterasuFormatSoldi(612000, 'EUR', decimalSeparator: '.'),
      '6,120$s€',
    );
  });

  test('fuso senza UTC', () {
    final l = lookupAppLocalizations(const Locale('it'));
    // Old label with the flags off; "fuso +9" with the 2.0.0 interface
    // (glossario: niente "UTC").
    expect(
      TripTransportLabels.offset('+09:00', l),
      amaterasuFormattatoriEnabled ? 'fuso +9' : 'UTC+09:00',
    );
    expect(l.formatZone('+9'), 'fuso +9');
  });

  test('viaggiatori sempre nello stesso ordine', () {
    expect(amaterasuNomiViaggiatori(['bea', 'Anna', 'carlo', 'anna']), [
      'Anna',
      'anna',
      'bea',
      'carlo',
    ]);
  });
}
