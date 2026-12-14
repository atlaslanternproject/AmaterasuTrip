// Test della regola dell'avviso "Nuova versione disponibile": quando
// proporre di ricaricare e ogni quanto controllare.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/update/amaterasu_update_notice.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('propone solo una build più nuova', () {
    expect(decideUpdate(current: 140, deployed: 141), isTrue);
    expect(decideUpdate(current: 140, deployed: 140), isFalse);
    expect(decideUpdate(current: 141, deployed: 140), isFalse);
  });

  test('nessun avviso se un numero manca', () {
    expect(decideUpdate(current: null, deployed: 141), isFalse);
    expect(decideUpdate(current: 140, deployed: null), isFalse);
  });

  test('"Più tardi" non ripropone la stessa build', () {
    expect(decideUpdate(current: 140, deployed: 141, dismissed: 141), isFalse);
    expect(decideUpdate(current: 140, deployed: 142, dismissed: 141), isTrue);
  });

  test('al massimo un controllo ogni 30 minuti', () {
    final t = DateTime(2026, 12, 14, 10);
    expect(shouldCheckNow(null, t), isTrue);
    expect(shouldCheckNow(t, t.add(const Duration(minutes: 29))), isFalse);
    expect(shouldCheckNow(t, t.add(const Duration(minutes: 30))), isTrue);
  });

  test('interruttore spento finché non arriva l\'ok', () {
    expect(amaterasuUpdateNoticeEnabled, isFalse);
  });
}
