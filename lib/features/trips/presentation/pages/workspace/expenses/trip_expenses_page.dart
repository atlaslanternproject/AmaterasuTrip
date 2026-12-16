// Pagina Spese del workspace: schede condivise e personali,
// lista, dashboard, rimborsi e budget personale.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:amaterasutrip/core/appearance/amaterasu_entry_currency.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/widgets/filters/amaterasu_filter_icon_button.dart';
import 'package:flutter/material.dart';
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
import 'package:amaterasutrip/core/widgets/layout/amaterasu_info_panel.dart';
import 'trip_expenses_export_button.dart';

part 'trip_expenses_page_actions.dart';
part 'trip_expenses_page_widgets.dart';
part 'trip_expenses_page_wide.dart';
part 'trip_expenses_page_bar.dart';
part 'trip_expenses_page_mockup.dart';

class TripExpensesPage extends StatefulWidget {
  const TripExpensesPage({super.key, required this.tripId, this.api});

  final String tripId;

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
  BudgetExpenseFilters _filters = const BudgetExpenseFilters();
  String? _displayCurrency;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _restoreDisplayCurrency();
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
      appBar: _appBar(l10n, it),
      body: FutureBuilder<String>(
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

          return Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1050),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AmaterasuSpacing.md,
                  AmaterasuSpacing.legacy14,
                  AmaterasuSpacing.md,
                  AmaterasuSpacing.legacy40,
                ),
                children: amaterasuSpeseMockupEnabled
                    ? _mockupPhone(it, currency)
                    : [
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final personal = PersonalTripBudgetCard(
                              api: _api,
                              defaultCurrency: currency,
                              displayCurrency: _displayCurrency ?? currency,
                            );
                            final balances = BudgetUserSettlementSummary(
                              api: _api,
                              displayCurrency: _displayCurrency ?? currency,
                            );
                            if (constraints.maxWidth < 900) {
                              return Column(
                                children: [
                                  personal,
                                  const SizedBox(
                                    height: AmaterasuSpacing.legacy20,
                                  ),
                                  balances,
                                ],
                              );
                            }
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(child: personal),
                                const SizedBox(
                                  width: AmaterasuSpacing.legacy20,
                                ),
                                Expanded(child: balances),
                              ],
                            );
                          },
                        ),

                        const SizedBox(height: AmaterasuSpacing.legacy26),

                        _kindTabs(it),

                        const SizedBox(height: AmaterasuSpacing.legacy14),

                        BudgetCategoryDashboard(
                          personal: _showPersonal,
                          api: _api,
                          mainCurrency: currency,
                          displayCurrency: _displayCurrency ?? currency,
                          filters: _filters,
                          onFiltersChanged: (value) =>
                              setState(() => _filters = value),
                        ),

                        const SizedBox(height: AmaterasuSpacing.legacy28),

                        _sectionHeading(
                          budgetL10n(it).btPageTripExpenseList,
                          (amaterasuRoundedIconsEnabled
                              ? Icons.receipt_long_rounded
                              : Icons.receipt_long_outlined),
                        ),

                        StreamBuilder<Map<String, String>>(
                          stream: _api.budgetCategories(),
                          builder: (context, categories) => BudgetExpenseList(
                            api: _api,
                            private: _showPersonal,
                            displayCurrency: _displayCurrency ?? currency,
                            filters: _filters,
                            categoryNames: categories.data ?? const {},
                            onAdd: () => _addExpense(currency),
                          ),
                        ),
                      ],
              ),
            ),
          );
        },
      ),
    );
  }
}
