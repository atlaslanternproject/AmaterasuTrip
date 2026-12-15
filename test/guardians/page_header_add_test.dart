// Guardiano della regola fissa dell'11/12/2026 e del 14/12/2026 (passi 6s,
// 6t e 6v): "Aggiungi" solo da AmaterasuAddButton (il "+" rotondo e il "+"
// pieno), barra in basso solo da AmaterasuBottomBar, card solo dai
// componenti comuni (lib/core/widgets/cards/). Se fallisce: usa il
// componente comune invece di una copia con stile proprio.

import 'package:flutter_test/flutter_test.dart';

import 'guardian_scan.dart';

void main() {
  test('"Aggiungi" solo dal componente comune', () {
    final result = guardianCheck(
      (file) =>
          file.source.contains('FloatingActionButton(') ||
          RegExp(
            r'IconButton\.filled\([\s\S]{0,400}?Icons\.add\b',
          ).hasMatch(file.source),
      exceptions: const [],
      allowedPrefixes: const [
        'lib/core/widgets/buttons/amaterasu_add_button.dart',
      ],
    );
    expect(result.offenders, isEmpty, reason: 'Usa AmaterasuAddButton.');
  });

  test('barra in basso solo da AmaterasuBottomBar', () {
    final result = guardianCheck(
      (file) => file.source.contains('NavigationBar('),
      exceptions: const [],
      allowedPrefixes: const [
        'lib/core/widgets/navigation/amaterasu_bottom_bar.dart',
      ],
    );
    expect(result.offenders, isEmpty, reason: 'Usa AmaterasuBottomBar.');
  });

  test('card solo dai componenti comuni', () {
    // Eccezioni: card che oggi hanno uno stile proprio. Quando passano a
    // un componente comune toglile da qui (il test lo segnala).
    const exceptions = <String>[
      'lib/core/widgets/auth/amaterasu_email_verification_card.dart',
      'lib/core/widgets/settings/amaterasu_settings_card.dart',
      'lib/features/auth/presentation/widgets/login_card.dart',
      'lib/features/auth/presentation/widgets/register_card.dart',
      'lib/features/settings/presentation/pages/language/language_page.dart',
      'lib/features/settings/presentation/pages/profile/widgets/profile_edit_card.dart',
      'lib/features/settings/presentation/pages/profile/widgets/profile_view_card.dart',
      'lib/features/trips/presentation/pages/create_trip/cloud_archive/trip_cloud_archive_page.dart',
      'lib/features/trips/presentation/pages/create_trip/destination/widgets/destination_result_card.dart',
      'lib/features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stay_card.dart',
      'lib/features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stay_compact_card.dart',
      'lib/features/trips/presentation/pages/workspace/more/trip_more_card.dart',
      'lib/features/trips/presentation/pages/workspace/settings/management/trip_management_settings_page.dart',
      'lib/features/trips/presentation/pages/workspace/settings/privacy/trip_privacy_settings_page.dart',
      'lib/features/trips/presentation/pages/workspace/settings/travellers/trip_travellers_settings_page.dart',
      'lib/features/trips/presentation/pages/workspace/settings/trip_settings_page.dart',
      'lib/features/trips/presentation/pages/workspace/widgets/trip_workspace_card.dart',
      'lib/features/trips/presentation/widgets/trip_card.dart',
      'lib/features/trips/sections/widgets/trip_section_card.dart',
      'lib/features/trips/sections/widgets/trip_section_compact.dart',
    ];
    final result = guardianCheck(
      (file) =>
          RegExp(r'class _?\w*Card\b[^{]*extends').hasMatch(file.source) &&
          file.source.contains('BoxDecoration('),
      exceptions: exceptions,
      allowedPrefixes: const ['lib/core/widgets/cards/'],
    );
    expect(result.offenders, isEmpty, reason: 'Usa una card comune.');
    expect(
      result.cleanExceptions,
      isEmpty,
      reason: 'Questi file ora rispettano la regola: toglili dalle eccezioni.',
    );
  });
}
