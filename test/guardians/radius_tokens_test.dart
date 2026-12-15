// Guardiano dei raggi: niente BorderRadius.circular con un numero fuori da
// lib/core/theme; si usano i valori di AmaterasuRadius.
// Se fallisce: usa AmaterasuRadius (sm, sm2, md2, lg2, pill...).

import 'package:flutter_test/flutter_test.dart';

import 'guardian_scan.dart';

void main() {
  test('raggi solo dai token', () {
    // Eccezioni: file che oggi non rispettano la regola. Ognuno è
    // "da sistemare"; quando lo sistemi toglilo da qui (il test lo segnala).
    const exceptions = <String>[
      'lib/features/trips/bucket_list/presentation/widgets/bucket_place_photo.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_category_dashboard.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_category_dashboard_summary.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_category_dashboard_widgets.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_create_dialog.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_create_section.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_dialog_chrome.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_expense_list.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_payment_methods_editor.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_plan_block.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_traveler_tile.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/budget_user_settlement_summary.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/budget/presentation/personal_trip_budget_card.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_activity_card_part.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_activity_delete_request_part.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_activity_editor_part.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_deletion_review_part.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_focus_part.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_method_page_view.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/expenses/trip_expenses_page.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/expenses/trip_expenses_page_widgets.dart', // da sistemare (modulo approvato o spese)
      'lib/features/trips/presentation/pages/workspace/overview/phases/trip_home_tile.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/overview/trip_overview_page_widgets.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/widgets/trip_placeholder_page.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/widgets/trip_workspace_card.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/widgets/trip_workspace_header.dart', // da sistemare
      'lib/features/trips/presentation/widgets/trip_card.dart', // da sistemare
      'lib/features/trips/presentation/widgets/trip_section_title.dart', // da sistemare
    ];
    final pattern = RegExp(r'BorderRadius\.circular\(\s*\d');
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
