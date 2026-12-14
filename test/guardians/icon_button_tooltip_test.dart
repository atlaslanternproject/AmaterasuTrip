// Guardiano dei pulsanti a icona: ogni IconButton ha un tooltip (lo legge
// anche lo screen reader).
// Se fallisce: aggiungi tooltip: con un testo da lib/l10n.

import 'package:flutter_test/flutter_test.dart';

import 'guardian_scan.dart';

/// True when an IconButton(...) of [file] has no tooltip among its own
/// (first-level) arguments.
bool _missingTooltip(GuardianFile file) {
  final src = file.source;
  final call = RegExp(
    r'(?<![A-Za-z_])IconButton(\.(filled|filledTonal|outlined))?\(',
  );
  for (final match in call.allMatches(src)) {
    var depth = 0;
    final top = StringBuffer();
    for (var i = match.end - 1; i < src.length; i++) {
      final c = src[i];
      if ('([{'.contains(c)) depth++;
      if (')]}'.contains(c)) depth--;
      if (depth == 0) break;
      if (depth == 1) top.write(c);
    }
    if (!RegExp(r'tooltip\s*:').hasMatch(top.toString())) return true;
  }
  return false;
}

void main() {
  test('ogni IconButton ha un tooltip', () {
    // Eccezioni: file che oggi non rispettano la regola. Ognuno è
    // "da sistemare"; quando lo sistemi toglilo da qui (il test lo segnala).
    const exceptions = <String>[
      'lib/core/widgets/inputs/amaterasu_password_field.dart', // da sistemare
      'lib/features/settings/presentation/pages/account/account_email_dialogs.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/budget/presentation/budget_expense_details_dialog.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/map/trip_map_panel.dart', // da sistemare
      'lib/features/trips/map/trip_map_view.dart', // da sistemare
      'lib/features/trips/presentation/pages/create_trip/currency/trip_currency_picker_sheet.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/create_trip/destination/trip_destination_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/create_trip/destination/widgets/destination_search_field.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/create_trip/widgets/trip_name_field.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_deletion_review_part.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_method_page_view.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/expenses/trip_expenses_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/more/checklists/trip_checklist_detail_page.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/more/hotels/trip_hotels_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/more/trip_more_page.dart', // da sistemare
      'lib/features/trips/presentation/pages/workspace/settings/information/trip_information_settings_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/settings/management/trip_management_settings_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/settings/privacy/trip_privacy_settings_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/settings/travellers/trip_travellers_settings_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/settings/travellers/trip_traveller_profile_edit_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/settings/trip_settings_page.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/widgets/trip_placeholder_page.dart', // da sistemare
      'lib/features/trips/sections/widgets/trip_section_header.dart', // da sistemare
      'lib/features/trips/tools/search/trip_search_page.dart', // da sistemare
    ];
    final result = guardianCheck(_missingTooltip, exceptions: exceptions);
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
