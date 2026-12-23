// Guardiano dei fogli dal basso (quinto giro, blocco D): showModalBottomSheet
// solo nel foglio comune showAmaterasuSheet (lib/core/widgets/dialogs) e nei
// Filtri comuni. Se fallisce: usa showAmaterasuSheet invece di uno a mano.
// Giro 11 (C1): nessuna eccezione rimasta; e Dialog.fullscreen solo per il
// biglietto a tutto schermo e per l'editor di prima (novità spente).
// Avvisi in basso (SnackBar) solo da showAmaterasuMessage.

import 'package:flutter_test/flutter_test.dart';

import 'guardian_scan.dart';

void main() {
  test('fogli dal basso solo dai componenti comuni', () {
    // Eccezioni: file che oggi non rispettano la regola, tutti "da
    // sistemare" (molti nei moduli approvati: dopo il tuo ok).
    // Giro 11 (C1): every one now goes through showAmaterasuChoiceSheet.
    const exceptions = <String>[];
    final result = guardianCheck(
      (f) => f.lines.any((l) => l.contains('showModalBottomSheet')),
      exceptions: exceptions,
      allowedPrefixes: const [
        'lib/core/widgets/dialogs/',
        'lib/core/widgets/filters/amaterasu_filter_sheet.dart',
      ],
    );
    expect(
      result.offenders,
      isEmpty,
      reason: 'File nuovi che violano la regola: vedi il commento in cima.',
    );
    expect(
      result.cleanExceptions,
      isEmpty,
      reason: 'Questi file ora rispettano la regola: toglili dalle eccezioni.',
    );
  });

  test('niente popup a tutto schermo', () {
    final result = guardianCheck(
      (f) => f.lines.any((l) => l.contains('Dialog.fullscreen')),
      exceptions: const [
        // resta: il biglietto si guarda a tutto schermo, come una foto
        'lib/features/trips/presentation/pages/workspace/more/bookings/widgets/trip_reservation_ticket.dart',
        // resta: editor di prima, solo con le novità spente
        'lib/core/widgets/dialogs/amaterasu_editor_panel.dart',
      ],
    );
    expect(result.offenders, isEmpty);
    expect(result.cleanExceptions, isEmpty);
  });

  test('avvisi in basso solo dal messaggio comune', () {
    // Giro 11 (C1): a SnackBar is built only by showAmaterasuMessage, which
    // shows the centred notice when the news are on.
    final result = guardianCheck(
      (f) => f.lines.any((l) => l.contains('SnackBar(')),
      exceptions: const [],
      allowedPrefixes: const ['lib/core/widgets/dialogs/amaterasu_message.dart'],
    );
    expect(result.offenders, isEmpty);
  });
}
