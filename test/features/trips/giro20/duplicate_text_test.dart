// Giro 20 (punto 11): "Duplica viaggio" dice quello che il server fa
// davvero. Il testo elenca cosa si copia e cosa no, e l'elenco è uguale a
// quello di functions/src/trip-management/trip-duplication-policy.ts.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/l10n/app_localizations_it.dart';

void main() {
  final policy = File(
    'functions/src/trip-management/trip-duplication-policy.ts',
  ).readAsStringSync();
  final excluded = RegExp(
    r'excludedSubcollections = new Set<string>\(\[([\s\S]*?)\]\)',
  ).firstMatch(policy)!.group(1)!;

  test('what the text says is not copied, the server does not copy', () {
    for (final collection in [
      'stays',
      'transports',
      'reservations',
      'itinerary',
      'notes',
      'checklists',
      'memories',
      'budgetSharedExpenses',
    ]) {
      expect(excluded, contains('"$collection"'), reason: collection);
    }
    expect(excluded, isNot(contains('"bucketList"')));
  });

  test('the popup and the row no longer promise "all its content"', () {
    final l10n = AppLocalizationsIt();
    expect(
      l10n.tripManagementFinalDuplicateConfirmBody,
      isNot(contains('tutti')),
    );
    expect(
      l10n.tripManagementFinalDuplicateConfirmBody,
      startsWith('Copia nome, date, destinazione e bucket list.'),
    );
    expect(
      l10n.tripManagementFinalDuplicateConfirmBody,
      contains(
        'Alloggi, trasporti, prenotazioni, itinerario, note, checklist, '
        'ricordi e spese non si copiano.',
      ),
    );
    expect(
      l10n.tripManagementDuplicateSubtitle,
      'Copia nome, date, destinazione e bucket list',
    );
  });
}
