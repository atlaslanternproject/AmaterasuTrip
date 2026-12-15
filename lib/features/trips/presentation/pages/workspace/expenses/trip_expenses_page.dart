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
import 'package:amaterasutrip/features/trips/budget/presentation/budget_create_dialog.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_expense_list.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_user_settlement_summary.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/personal_trip_budget_card.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_l10n.dart';

import 'trip_expenses_export_button.dart';

part 'trip_expenses_page_actions.dart';
part 'trip_expenses_page_widgets.dart';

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

  static const _background = AmaterasuColors.surfaceDeep;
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
      appBar: AppBar(
        backgroundColor: _background,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        elevation: 0,
        foregroundColor: _cream,
        title: Text(
          l10n.budgetScreenTitle,
          style: const TextStyle(color: _cream, fontWeight: FontWeight.w700),
        ),
        actions: [
          AmaterasuFilterIconButton(
            keyPrefix: 'expenses',
            activeCount: _activeFilters,
            onPressed: _openExpenseFilters,
          ),
          FutureBuilder<String>(
            future: _currency,
            builder: (context, currencyResult) {
              if (!currencyResult.hasData) {
                return const SizedBox.shrink();
              }
              return IconButton(
                tooltip: l10n.budgetAddExpense,
                onPressed: () => _addExpense(currencyResult.data!),
                icon: const Icon(
                  Icons.add_circle_outline_rounded,
                  color: _orange,
                  size: 27,
                ),
              );
            },
          ),
          TripExpensesExportButton(
            api: _api,
            onRefresh: _refresh,
            refreshLabel: budgetL10n(it).btPageRefresh,
          ),
          const SizedBox(width: AmaterasuSpacing.sm),
        ],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.go('/trips/${widget.tripId}/more'),
        ),
      ),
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

          return Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1050),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 40),
                children: [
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
                            const SizedBox(height: 20),
                            balances,
                          ],
                        );
                      }
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: personal),
                          const SizedBox(width: 20),
                          Expanded(child: balances),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 26),

                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: AmaterasuColors.surfaceRaised,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        _tab(
                          label: budgetL10n(it).btPageShared,
                          icon: (amaterasuRoundedIconsEnabled
                              ? Icons.groups_rounded
                              : Icons.groups_outlined),
                          selected: !_showPersonal,
                          onTap: () => setState(() => _showPersonal = false),
                        ),
                        _tab(
                          label: budgetL10n(it).btPagePersonal,
                          icon: Icons.lock_outline_rounded,
                          selected: _showPersonal,
                          onTap: () => setState(() => _showPersonal = true),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  BudgetCategoryDashboard(
                    personal: _showPersonal,
                    api: _api,
                    mainCurrency: currency,
                    displayCurrency: _displayCurrency ?? currency,
                    filters: _filters,
                    onFiltersChanged: (value) =>
                        setState(() => _filters = value),
                  ),

                  const SizedBox(height: 28),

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
