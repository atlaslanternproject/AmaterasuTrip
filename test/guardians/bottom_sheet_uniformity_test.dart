// Guardiano dei fogli dal basso (quinto giro, blocco D): showModalBottomSheet
// solo nel foglio comune showAmaterasuSheet (lib/core/widgets/dialogs) e nei
// Filtri comuni. Se fallisce: usa showAmaterasuSheet invece di uno a mano.

import 'package:flutter_test/flutter_test.dart';

import 'guardian_scan.dart';

void main() {
  test('fogli dal basso solo dai componenti comuni', () {
    // Eccezioni: file che oggi non rispettano la regola, tutti "da
    // sistemare" (molti nei moduli approvati: dopo il tuo ok).
    const exceptions = <String>[
      'lib/core/time_zones/amaterasu_zone_field.dart', // da sistemare
      'lib/features/settings/presentation/pages/profile/profile_photo_source_sheet.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_currency_choice.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_expenses_toolbar.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/create_trip/cloud_archive/trip_cloud_archive_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/create_trip/create_trip_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_deletion_review_part.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_method_page_view.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/settings/information/trip_information_settings_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/settings/travellers/trip_travellers_member_actions.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/widgets/trip_cover_source_sheet.dart', // da sistemare
    ];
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
}
