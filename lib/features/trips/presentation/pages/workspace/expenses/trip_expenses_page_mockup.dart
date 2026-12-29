// Parte di trip_expenses_page.dart (giro 2 del 16/12, tavole SpeseHome e
// SpeseComputer): l'ordine dei blocchi delle tavole. Gruppo / Personali in
// cima, "La tua situazione" in due riquadri con il pulsante Conti (pagina a
// parte), il budget per categoria, il mio budget e le spese per giorno.
// Stessi componenti e stessi calcoli di prima.

// ignore_for_file: invalid_use_of_protected_member
part of 'trip_expenses_page.dart';

extension _TripExpensesPageMockup on _TripExpensesPageState {
  void _openConti(String shown) =>
      openSpeseConti(context, api: _api, displayCurrency: shown);

  void _pickExpense(String id, Map<String, dynamic> data) => setState(() {
    _pickedId = id;
    _pickedData = data;
    _pickedPersonal = _showPersonal;
    _pickedList = _showPersonal
        ? _api.privateExpenses()
        : _api.sharedExpenses();
  });

  /// Giro 20 (punto 7): another tab never keeps the detail of this one.
  void _showKind(bool personal) => setState(() {
    if (personal != _showPersonal) _closeExpense();
    _showPersonal = personal;
  });

  void _closeExpense() {
    _pickedId = null;
    _pickedData = null;
    _pickedList = null;
  }

  /// The chosen expense in the common info panel (table on the computer).
  Widget? _expenseSheet(String shown) {
    final id = _pickedId;
    final data = _pickedData;
    if (!_table || id == null || data == null) return null;
    if (_pickedPersonal != _showPersonal) return null;
    // The detail follows the expense: cancelled or gone, it closes.
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: _pickedList,
      builder: (context, list) {
        final docs = list.data?.docs;
        final live = docs == null
            ? data
            : docs.where((d) => d.id == id).firstOrNull?.data();
        if (live == null || live['lifecycle'] == 'cancelled') {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && _pickedId == id) setState(_closeExpense);
          });
          return const SizedBox.shrink();
        }
        return _expensePanel(id, live, shown);
      },
    );
  }

  Widget _expensePanel(String id, Map<String, dynamic> data, String shown) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AmaterasuSpacing.md),
      child: AmaterasuInfoPanel(
        key: Key('spese-info-$id'),
        child: BudgetExpenseDetailsDialog(
          expense: data,
          expenseId: id,
          api: _api,
          isPrivate: _pickedPersonal,
          displayCurrency: shown,
          embedded: true,
        ),
      ),
    );
  }

  /// "La tua situazione" in two tiles with the Conti button.
  Widget _situationTiles(String shown) {
    final tiles = BudgetUserSettlementSummary(
      api: _api,
      displayCurrency: shown,
      onConti: () => _openConti(shown),
    );
    // Terzo giro, blocco E: "Hai speso X · gruppo Y" from the server.
    if (!amaterasuSpeseTotaleEnabled) return tiles;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        tiles,
        SpeseV2SpentRow(summary: _api.spendingSummary),
      ],
    );
  }

  /// Budget per categoria and, under it, my budget.
  List<Widget> _budgetBlocks(String currency, String shown) => [
    BudgetCategoryDashboard(
      personal: _showPersonal,
      api: _api,
      mainCurrency: currency,
      displayCurrency: shown,
      filters: _filters,
      onFiltersChanged: (value) => setState(() => _filters = value),
    ),
    const SizedBox(height: AmaterasuSpacing.md),
    PersonalTripBudgetCard(
      api: _api,
      defaultCurrency: currency,
      displayCurrency: shown,
    ),
  ];

  /// The phone page in the order of SpeseHome.
  List<Widget> _mockupPhone(bool it, String currency) {
    final shown = _displayCurrency ?? currency;
    return [
      _kindTabs(it),
      const SizedBox(height: AmaterasuSpacing.md),
      _situationTiles(shown),
      const SizedBox(height: AmaterasuSpacing.lg),
      ..._budgetBlocks(currency, shown),
      const SizedBox(height: AmaterasuSpacing.lg),
      _sectionHeading(
        budgetL10n(it).btPageTripExpenseList,
        Icons.receipt_long_rounded,
      ),
      StreamBuilder<Map<String, String>>(
        stream: _api.budgetCategories(),
        builder: (context, categories) => BudgetExpenseList(
          api: _api,
          private: _showPersonal,
          displayCurrency: shown,
          filters: _filters,
          categoryNames: categories.data ?? const {},
          onAdd: () => _addExpense(currency),
        ),
      ),
    ];
  }
}
