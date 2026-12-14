// Guardiano delle dimensioni del testo: niente fontSize con un numero fuori
// da lib/core/theme; si usano gli stili di AmaterasuText.
// Se fallisce: usa AmaterasuText (con .copyWith per il colore).

import 'package:flutter_test/flutter_test.dart';

import 'guardian_scan.dart';

void main() {
  test('dimensioni del testo solo dai token', () {
    // Eccezioni: file che oggi non rispettano la regola. Ognuno è
    // "da sistemare"; quando lo sistemi toglilo da qui (il test lo segnala).
    const exceptions = <String>[
      'lib/core/changelog/amaterasu_whats_new.dart', // da sistemare
      'lib/core/places/widgets/amaterasu_contact_dialog.dart', // da sistemare
      'lib/core/places/widgets/amaterasu_contact_row.dart', // da sistemare
      'lib/core/places/widgets/amaterasu_place_photo_marks.dart', // da sistemare
      'lib/core/places/widgets/amaterasu_place_photo_parts.dart', // da sistemare
      'lib/core/time_zones/amaterasu_zone_field.dart', // da sistemare
      'lib/core/widgets/buttons/amaterasu_primary_button.dart', // da sistemare
      'lib/core/widgets/common/amaterasu_pill.dart', // da sistemare
      'lib/core/widgets/common/amaterasu_status_pill.dart', // da sistemare
      'lib/core/widgets/dialogs/amaterasu_confirm.dart', // da sistemare
      'lib/core/widgets/feedback/amaterasu_error_box.dart', // da sistemare
      'lib/core/widgets/feedback/amaterasu_toast.dart', // da sistemare
      'lib/core/widgets/filters/amaterasu_filter_bar.dart', // da sistemare
      'lib/core/widgets/filters/amaterasu_filter_sheet.dart', // da sistemare
      'lib/core/widgets/inputs/amaterasu_fold_section.dart', // da sistemare
      'lib/core/widgets/mascot/amaterasu_speech_bubble.dart', // da sistemare
      'lib/core/widgets/navigation/amaterasu_bottom_bar.dart', // da sistemare
      'lib/core/widgets/settings/amaterasu_settings_card.dart', // da sistemare (modulo approvato o spese)
      'lib/features/auth/presentation/pages/create_username_page.dart', // da sistemare
      'lib/features/auth/presentation/pages/google_auth.dart', // da sistemare
      'lib/features/auth/presentation/widgets/login_card.dart', // da sistemare
      'lib/features/auth/presentation/widgets/register_card.dart', // da sistemare
      'lib/features/home/presentation/pages/home_page.dart', // da sistemare
      'lib/features/settings/presentation/pages/account/account_delete_dialog.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/account/account_delete_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/account/account_email_widgets.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/account/account_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/account/account_password_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/account/account_security_recovery_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/appearance/appearance_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/appearance/appearance_page_cards.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/data/data_connection_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/data/data_storage_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/data/data_sync_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/data/data_sync_settings_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/information/information_credits_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/information/information_licenses_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/information/information_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/information/information_sub_item.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/language/language_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/privacy/privacy_consent_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/privacy/privacy_export_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/privacy/privacy_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/privacy/privacy_permissions_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/profile/widgets/profile_edit_card.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/profile/widgets/profile_header.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/profile/widgets/profile_info_row.dart', // da sistemare (modulo approvato o spese)
      'lib/features/settings/presentation/pages/settings_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/support/presentation/compliance_page.dart', // da sistemare
      'lib/features/support/presentation/support_page.dart', // da sistemare
      'lib/features/trips/bucket_list/presentation/widgets/bucket_place_photo.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_category_dashboard.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_category_dashboard_summary.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_category_dashboard_widgets.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_charts_trend.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_create_dialog.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_create_dialog_preview.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_create_section.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_declare_payment_dialog.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_dialog_chrome.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_display_amount.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_expense_details_dialog.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_expense_details_dialog_labels.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_expense_list.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_expenses_toolbar.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_fx_manual_dialog.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_history_view.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_plan_block.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_reimbursements_panel.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_reimbursements_panel_actions.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_reimbursements_panel_close_debt_dialog.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_reimbursements_panel_mark_paid.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_reimbursements_panel_request.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_revision_panel.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_revision_panel_edit.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_user_settlement_summary.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_user_settlement_summary_data.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/personal_trip_budget_card.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/itinerary/presentation/trip_itinerary_actual_pick.dart', // da sistemare
      'lib/features/trips/itinerary/presentation/trip_itinerary_add.dart', // da sistemare
      'lib/features/trips/itinerary/presentation/trip_itinerary_add_search.dart', // da sistemare
      'lib/features/trips/itinerary/presentation/trip_itinerary_day_view.dart', // da sistemare
      'lib/features/trips/itinerary/presentation/trip_itinerary_leg.dart', // da sistemare
      'lib/features/trips/itinerary/presentation/trip_itinerary_outside.dart', // da sistemare
      'lib/features/trips/itinerary/presentation/trip_itinerary_reorder.dart', // da sistemare
      'lib/features/trips/itinerary/presentation/trip_itinerary_tile.dart', // da sistemare
      'lib/features/trips/itinerary/presentation/trip_itinerary_timeline.dart', // da sistemare
      'lib/features/trips/map/trip_map_info.dart', // da sistemare
      'lib/features/trips/map/trip_map_legend.dart', // da sistemare
      'lib/features/trips/map/trip_map_missing.dart', // da sistemare
      'lib/features/trips/map/trip_map_panel.dart', // da sistemare
      'lib/features/trips/map/trip_map_view.dart', // da sistemare
      'lib/features/trips/presentation/pages/create_trip/cloud_archive/google_drive_folder_browser_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/create_trip/cloud_archive/trip_cloud_archive_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/create_trip/create_trip_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/create_trip/currency/trip_currency_picker_sheet.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/create_trip/destination/trip_destination_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/create_trip/destination/widgets/destination_result_card.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/create_trip/destination/widgets/destination_search_field.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/create_trip/destination/widgets/destination_world_map.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/create_trip/trip_created_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/create_trip/widgets/create_trip_button.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/create_trip/widgets/trip_cloud_selector.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/create_trip/widgets/trip_cover_picker.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/create_trip/widgets/trip_currency_selector.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/create_trip/widgets/trip_date_selector.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/create_trip/widgets/trip_destination_field.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/create_trip/widgets/trip_name_field.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/trips_page.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_activity_card_part.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_activity_editor_part.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_deletion_review_part.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_method_page_view.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/expenses/trip_expenses_page_widgets.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/more/bookings/widgets/trip_reservation_ticket.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/more/checklists/trip_checklist_detail_page.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/more/checklists/widgets/trip_checklist_entry_row.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/more/checklists/widgets/trip_checklist_progress.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/more/hotels/editor/trip_stay_dates_section.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/more/hotels/editor/trip_stay_editor.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/more/hotels/editor/trip_stay_guests_notes_sections.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/more/hotels/editor/trip_stay_place_section.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/more/hotels/trip_hotels_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stay_cancellation_chip.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stay_card.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stay_card_dates.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stay_card_details.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stay_compact_card.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stay_details_row.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stay_expense_footer.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stay_status_chip.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stay_type_chip.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stays_empty.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stays_gaps_banner.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stays_overlap_banner.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/more/notes/widgets/trip_note_entry.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/more/restaurants/widgets/trip_restaurant_votes_bar.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/more/shopping/widgets/trip_shopping_entries.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/more/trip_more_page.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/overview/phases/trip_home_after_tiles.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/overview/phases/trip_home_countdown.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/overview/phases/trip_home_debts_tile.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/overview/phases/trip_home_tile.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/overview/trip_overview_page.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/overview/trip_overview_page_hero.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/overview/trip_overview_page_widgets.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/settings/information/trip_information_settings_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/settings/management/trip_management_settings_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/settings/privacy/trip_privacy_settings_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/settings/travellers/trip_traveller_profile_edit_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/settings/travellers/trip_travellers_settings_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/settings/trip_settings_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/widgets/trip_placeholder_page.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/widgets/trip_workspace_bottom_bar.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/widgets/trip_workspace_card.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/widgets/trip_workspace_header.dart', // da sistemare
      'lib/features/trips/presentation/widgets/trip_card.dart', // da sistemare
      'lib/features/trips/presentation/widgets/trip_section_title.dart', // da sistemare
      'lib/features/trips/sections/bucket/trip_bucket_group.dart', // da sistemare
      'lib/features/trips/sections/editor/trip_section_categories_block.dart', // da sistemare
      'lib/features/trips/sections/editor/trip_section_editor_frame.dart', // da sistemare
      'lib/features/trips/sections/editor/trip_section_place_field.dart', // da sistemare
      'lib/features/trips/sections/widgets/trip_section_card.dart', // da sistemare
      'lib/features/trips/sections/widgets/trip_section_card_parts.dart', // da sistemare
      'lib/features/trips/sections/widgets/trip_section_compact.dart', // da sistemare
      'lib/features/trips/sections/widgets/trip_section_empty.dart', // da sistemare
      'lib/features/trips/sections/widgets/trip_section_expense_widgets.dart', // da sistemare
      'lib/features/trips/sections/widgets/trip_section_header.dart', // da sistemare
      'lib/features/trips/sections/widgets/trip_section_hours_sheet.dart', // da sistemare
      'lib/features/trips/sections/widgets/trip_section_info.dart', // da sistemare
      'lib/features/trips/sections/widgets/trip_section_list.dart', // da sistemare
      'lib/features/trips/sections/widgets/trip_section_notice.dart', // da sistemare
      'lib/features/trips/sections/widgets/trip_section_personal_expense.dart', // da sistemare
      'lib/features/trips/tools/audit/trip_audit_expenses.dart', // da sistemare
      'lib/features/trips/tools/audit/trip_audit_tile.dart', // da sistemare
      'lib/features/trips/tools/convert/trip_convert_currency_block.dart', // da sistemare
      'lib/features/trips/tools/convert/trip_convert_units_block.dart', // da sistemare
      'lib/features/trips/tools/country_info/trip_country_info_entries.dart', // da sistemare
      'lib/features/trips/tools/search/trip_search_parts.dart', // da sistemare
      'lib/features/trips/tools/stats/trip_stats_expenses.dart', // da sistemare
      'lib/features/trips/tools/stats/trip_stats_page.dart', // da sistemare
      'lib/features/trips/tools/stats/trip_stats_planned_block.dart', // da sistemare
      'lib/features/trips/tools/weather/trip_weather_body.dart', // da sistemare
      'lib/features/trips/tools/weather/trip_weather_info_blocks.dart', // da sistemare
      'lib/features/trips/tools/weather/trip_weather_tiles.dart', // da sistemare
    ];
    final pattern = RegExp(r'fontSize:\s*\d');
    final result = guardianCheck(
      (f) => pattern.hasMatch(f.source),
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
