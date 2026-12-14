// Guardiano dei colori: niente Color(0x...) fuori da lib/core/theme; i
// colori si prendono da AmaterasuColors.
// Se fallisce: usa un token esistente o aggiungine uno in AmaterasuColors.

import 'package:flutter_test/flutter_test.dart';

import 'guardian_scan.dart';

void main() {
  test('colori solo dai token del tema', () {
    // Eccezioni: file che oggi non rispettano la regola. Ognuno è
    // "da sistemare"; quando lo sistemi toglilo da qui (il test lo segnala).
    const exceptions = <String>[
      'lib/core/places/widgets/amaterasu_place_photo_marks.dart', // da sistemare
      'lib/core/places/widgets/amaterasu_place_photo_parts.dart', // da sistemare
      'lib/core/widgets/auth/amaterasu_email_verification_card.dart', // da sistemare
      'lib/core/widgets/navigation/amaterasu_bottom_bar.dart', // da sistemare
      'lib/core/widgets/settings/amaterasu_settings_card.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/settings/presentation/pages/account/account_delete_dialog.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/settings/presentation/pages/account/account_delete_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/settings/presentation/pages/account/account_password_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/settings/presentation/pages/account/account_security_recovery_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/settings/presentation/pages/data/data_storage_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/settings/presentation/pages/data/data_sync_settings_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/settings/presentation/pages/profile/profile_username_dialog.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/settings/presentation/pages/profile/widgets/profile_edit_card.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/bucket_list/presentation/widgets/bucket_place_photo.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_create_dialog.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_create_section.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_dialog_chrome.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_expense_list.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_payment_methods_editor.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_traveler_tile.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_user_settlement_summary.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/personal_trip_budget_card.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/create_trip/destination/trip_destination_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/create_trip/destination/widgets/destination_result_card.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/create_trip/destination/widgets/destination_search_field.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/create_trip/destination/widgets/destination_world_map.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/create_trip/trip_created_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/create_trip/widgets/create_trip_button.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/create_trip/widgets/trip_cover_picker.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/trips_page.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_activity_card_part.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_activity_editor_part.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_deletion_review_part.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_method_page_view.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stay_card.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/overview/trip_overview_page_hero.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/overview/trip_overview_page_hero_parts.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/overview/trip_overview_page_widgets.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/settings/information/trip_information_settings_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/settings/travellers/trip_travellers_settings_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/settings/travellers/trip_traveller_profile_edit_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/widgets/trip_workspace_bottom_bar.dart', // da sistemare
      'lib/features/trips/presentation/widgets/trip_card.dart', // da sistemare
    ];
    final color = RegExp(r'Color\(0x');
    final result = guardianCheck(
      (f) => f.lines.any(color.hasMatch),
      exceptions: exceptions,
      allowedPrefixes: const ['lib/core/theme/'],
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
