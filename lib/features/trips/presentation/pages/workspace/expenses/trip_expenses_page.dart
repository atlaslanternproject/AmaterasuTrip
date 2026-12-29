// Pagina Spese del workspace: schede condivise e personali,
// lista, dashboard, rimborsi e budget personale.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:amaterasutrip/core/appearance/amaterasu_entry_currency.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/widgets/filters/amaterasu_filter_icon_button.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/trip_can_gate.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/features/trips/budget/presentation/budget_api.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_category_dashboard.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_expense_filters.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_expenses_toolbar.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_create.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_expense_list.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_user_settlement_summary.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/personal_trip_budget_card.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_expense_table.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_l10n.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_conti_page.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_spent_row.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_expense_details_dialog.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_fit_row.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_info_panel.dart';
import 'trip_expenses_export_button.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_add_button.dart';
import 'package:amaterasutrip/core/widgets/filters/amaterasu_filter_bar.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_header.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_segments.dart';

part 'trip_expenses_page_actions.dart';
part 'trip_expenses_page_widgets.dart';
part 'trip_expenses_page_wide.dart';
part 'trip_expenses_page_bar.dart';
part 'trip_expenses_page_mockup.dart';
part 'trip_expenses_page_phone.dart';
part 'trip_expenses_page_header_v2.dart';

class TripExpensesPage extends StatefulWidget {
  const TripExpensesPage({
    super.key,
    required this.tripId,
    this.api,
    this.openConti = false,
  });

  final String tripId;

  /// Giro 20 (punto 18): "Conti" of the Dopo bar opens Conti right away.
  final bool openConti;

  /// Defaults to the Firebase-backed API; replaceable in widget tests.
  final BudgetApi? api;

  @override
  State<TripExpensesPage> createState() => _TripExpensesPageState();
}

class _TripExpensesPageState extends State<TripExpensesPage> {
  late final BudgetApi _api = widget.api ?? BudgetApi(widget.tripId);
  late Future<String> _currency = _api.tripCurrency();
  int _refreshTick = 0;

  bool _showPersonal = false;
  bool _table = amaterasuSpeseMockupEnabled;

  String? _pickedId; // giro 2: expense in the info panel (computer)
  Map<String, dynamic>? _pickedData;

  /// Giro 20 (punto 7): the tab and the live list of the picked expense.
  bool _pickedPersonal = false;
  Stream<QuerySnapshot<Map<String, dynamic>>>? _pickedList;
  BudgetExpenseFilters _filters = const BudgetExpenseFilters();
  String? _displayCurrency;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _restoreDisplayCurrency();
      if (mounted && widget.openConti) {
        _currency.then((c) {
          if (mounted) _openConti(_displayCurrency ?? c);
        });
      }
    });
    // B8.6: keep traveler names inside shared expenses (best effort).
    _api.syncParticipantNames;
  }

  static const _background = AmaterasuColors.page;
  static const _cream = AmaterasuColors.textPrimary;
  static const _muted = AmaterasuColors.textSecondary;
  static const _orange = AmaterasuColors.accentBudget;
  static const _gold = AmaterasuColors.accentGold;

  @override
  Widget build(BuildContext context) {
    final it = Localizations.localeOf(context).languageCode == 'it';
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: _background,
      appBar: amaterasuPiuFiltriEnabled ? null : _appBar(l10n, it),
      floatingActionButton: _fabV2(l10n),
      body: _withHeaderV2(
        l10n,
        it,
        FutureBuilder<String>(
          key: ValueKey<int>(_refreshTick),
          future: _currency,
          builder: (context, result) {
            if (result.hasError) {
              return Center(
                child: Text(
                  budgetL10n(it).btPageUnableToLoadTrip,
                  style: const TextStyle(color: _cream),
                ),
              );
            }

            if (!result.hasData) {
              return const Center(child: AmaterasuLoader());
            }
            final currency = result.data!;
            if (_wide(context)) return _wideBody(it, currency);

            return _phoneBody(it, currency);
          },
        ),
      ),
    );
  }
}
