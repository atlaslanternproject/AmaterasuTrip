// Registro leggibile (ottavo giro, blocco C): i cambiamenti diventano frasi
// italiane senza identificativi né nomi tecnici, e le modifiche avanti e
// indietro dello stesso minuto si uniscono in una voce.

import 'package:amaterasutrip/features/trips/tools/audit/trip_audit_data.dart';
import 'package:amaterasutrip/features/trips/tools/audit/trip_audit_readable.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final l10n = AppLocalizationsIt();
  String? line(String field, String before, String after) =>
      tripAuditChangeLine(
        l10n,
        (field: field, before: before, after: after),
        nameOf: (uid) => uid == 'emXsnQ' ? 'Yato' : 'Ex viaggiatore',
        dateOf: (d) => '${d.day}/${d.month}',
      );

  test('changes in Italian sentences, never identifiers', () {
    expect(line('bought', 'false', 'true'), 'Segnato come comprato');
    expect(line('boughtByUid', '', 'emXsnQ'), isNull);
    expect(line('paidByUid', '', 'emXsnQ'), 'Pagato da: Yato');
    expect(line('zone', '', 'Dubai'), 'Zona: Dubai');
    expect(line('name', 'Volo', 'Volo AZ'), 'Nome: da Volo a Volo AZ');
    expect(line('notes', 'ciao', ''), 'Note: tolto');
    expect(line('expenseId', '', 'abc123'), 'Spesa collegata: cambiato');
    expect(line('checkInHoursBefore', '2', '3'), isNull);
    expect(line('latitude', '1', '2'), isNull);
  });

  test('edits back and forth in the same minute become one entry', () {
    TripAuditEntry e(String id, int second, String before, String after) =>
        TripAuditEntry(
          id: id,
          section: 'restaurants',
          itemId: 'r1',
          itemName: 'Kamakura',
          action: 'update',
          actorUid: 'emXsnQ',
          at: DateTime(2026, 12, 22, 10, 30, second),
          changes: [(field: 'zone', before: before, after: after)],
        );
    // Newest first: Dubai -> '' after '' -> Dubai: back as it was.
    final merged = tripAuditMerge([
      e('b', 40, 'Dubai', ''),
      e('a', 10, '', 'Dubai'),
    ]);
    expect(merged, hasLength(1));
    expect(merged.single.changes, isEmpty);
    final kept = tripAuditMerge([
      e('b', 40, 'Dubai', 'Doha'),
      e('a', 10, '', 'Dubai'),
    ]);
    expect(kept.single.changes.single.before, '');
    expect(kept.single.changes.single.after, 'Doha');
  });

  test('the sentence says what the item was', () {
    expect(
      l10n.auditSentenceV2(
        'delete',
        'Yato',
        l10n.auditKindV2('restaurants'),
        'Kamakura',
      ),
      'Yato ha eliminato il ristorante «Kamakura»',
    );
  });
}
