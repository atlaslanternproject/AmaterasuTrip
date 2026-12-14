// Guardiano dei popup: SnackBar, AlertDialog e showDialog solo nei
// componenti comuni di lib/core/widgets/dialogs (confirmAmaterasuAction,
// showAmaterasuSheet, showAmaterasuMessage...).
// Se fallisce: usa uno di quei componenti invece di scriverne uno a mano.

import 'package:flutter_test/flutter_test.dart';

import 'guardian_scan.dart';

void main() {
  test('popup solo dai componenti comuni', () {
    // Eccezioni: file che oggi non rispettano la regola. Ognuno è
    // "da sistemare"; quando lo sistemi toglilo da qui (il test lo segnala).
    const exceptions = <String>[
      'lib/core/links/amaterasu_link_opener.dart', // da sistemare
      'lib/core/media/web_media_consent_dialog.dart', // da sistemare
      'lib/core/places/widgets/amaterasu_contact_dialog.dart', // da sistemare
      'lib/core/places/widgets/amaterasu_place_photo_viewer.dart', // da sistemare
      'lib/features/auth/presentation/widgets/login_card.dart', // da sistemare
      'lib/features/settings/presentation/pages/account/account_delete_dialog.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/settings/presentation/pages/account/account_delete_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/settings/presentation/pages/account/account_delete_reauthentication.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/settings/presentation/pages/account/account_email_actions.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/settings/presentation/pages/account/account_email_dialogs.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/settings/presentation/pages/account/account_password_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/settings/presentation/pages/appearance/appearance_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/settings/presentation/pages/privacy/privacy_export_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/settings/presentation/pages/profile/profile_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/settings/presentation/pages/profile/profile_username_dialog.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_category_edit_dialog.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_category_picker.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_create_dialog.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_create_dialog_preview.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_declare_payment_dialog.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_expense_controls.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_expense_details_dialog.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_expense_list.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_fx_manual_dialog.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_plan_dialog.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_reimbursements_panel_actions.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_reimbursements_panel_close_debt_dialog.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_reimbursements_panel_mark_paid.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_reimbursements_panel_request.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_revision_panel_edit.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_void_payment_dialog.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/personal_trip_budget_card_edit.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/itinerary/presentation/trip_itinerary_add_element.dart', // da sistemare
      'lib/features/trips/itinerary/presentation/trip_itinerary_screen.dart', // da sistemare
      'lib/features/trips/presentation/pages/create_trip/cloud_archive/google_drive_folder_browser_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/create_trip/cloud_archive/trip_cloud_archive_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/create_trip/create_trip_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/create_trip/trip_created_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/invite/trip_invite_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_activity_delete_request_part.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_activity_editor_part.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_deletion_review_part.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_method_vote.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/expenses/trip_expenses_export_button.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/expenses/trip_expenses_page_actions.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/more/bookings/trip_bookings_page.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/more/bookings/widgets/trip_reservation_ticket.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/more/checklists/trip_checklists_page.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/more/checklists/trip_checklist_detail_actions.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/more/checklists/widgets/trip_checklist_import.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/more/hotels/editor/trip_stay_editor_dialog.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/more/hotels/trip_hotels_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stay_delete.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stay_expense_actions.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stay_expense_button.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stay_expense_footer.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/more/memories/trip_memories_page.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/more/notes/trip_notes_page.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/more/restaurants/trip_restaurants_page.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/more/saved_places/trip_saved_places_page.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/more/shopping/trip_shopping_tab.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/more/transport/trip_transport_page.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/overview/phases/trip_home_during_tiles.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/settings/information/trip_information_settings_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/settings/management/trip_delete_confirmation_dialog.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/settings/management/trip_management_settings_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/settings/travellers/trip_travellers_settings_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/settings/travellers/trip_traveller_profile_edit_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/sections/editor/trip_section_editor_frame.dart', // da sistemare
      'lib/features/trips/sections/widgets/trip_section_delete.dart', // da sistemare
      'lib/features/trips/sections/widgets/trip_section_expense_actions.dart', // da sistemare
      'lib/features/trips/sections/widgets/trip_section_expense_widgets.dart', // da sistemare
      'lib/features/trips/sections/widgets/trip_section_list.dart', // da sistemare
      'lib/features/trips/sections/widgets/trip_section_personal_expense.dart', // da sistemare
      'lib/features/trips/tools/export/trip_export_page.dart', // da sistemare
      'lib/features/trips/tools/export/trip_export_pdf_block.dart', // da sistemare
    ];
    final popup = RegExp(
      r'SnackBar\(|showSnackBar|AlertDialog\(|showDialog[<(]',
    );
    final result = guardianCheck(
      (f) => f.lines.any(popup.hasMatch),
      exceptions: exceptions,
      allowedPrefixes: const ['lib/core/widgets/dialogs/'],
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
