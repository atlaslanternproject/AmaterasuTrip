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
      'lib/features/trips/presentation/pages/create_trip/cloud_archive/google_drive_folder_browser_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/create_trip/cloud_archive/trip_cloud_archive_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/trips_page.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_activity_card_part.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_activity_editor_part.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_deletion_review_part.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_method_page_view.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/expenses/trip_expenses_page_widgets.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/overview/phases/trip_home_after_tiles.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/overview/phases/trip_home_countdown.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/overview/phases/trip_home_debts_tile.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/overview/phases/trip_home_tile.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/overview/trip_overview_page.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/overview/trip_overview_page_hero.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/overview/trip_overview_page_widgets.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/widgets/trip_placeholder_page.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/widgets/trip_workspace_bottom_bar.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/widgets/trip_workspace_card.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/widgets/trip_workspace_header.dart', // da sistemare
      'lib/features/trips/presentation/widgets/trip_card.dart', // da sistemare
      'lib/features/trips/presentation/widgets/trip_section_title.dart', // da sistemare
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
