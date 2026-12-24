// Parte di trip_expenses_page.dart: il corpo della pagina sul telefono
// (spostato qui senza cambiamenti nel settimo giro, per il limite delle
// 200 righe del file della pagina).

// ignore_for_file: invalid_use_of_protected_member
part of 'trip_expenses_page.dart';

extension _TripExpensesPagePhone on _TripExpensesPageState {
  Widget _phoneBody(bool it, String currency) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1050),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AmaterasuSpacing.md,
            AmaterasuSpacing.legacy14,
            AmaterasuSpacing.md,
            // Giro 14 (punto 23): the last expense is never under the "+".
            AmaterasuSpacing.aboveBottomBar,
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
                            const SizedBox(height: AmaterasuSpacing.legacy20),
                            balances,
                          ],
                        );
                      }
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: personal),
                          const SizedBox(width: AmaterasuSpacing.legacy20),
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
  }
}
