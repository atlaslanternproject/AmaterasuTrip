// Pagina Spese: la barra in alto con titolo, Filtri, Aggiungi spesa ed
// esportazione (parte di trip_expenses_page.dart).

part of 'trip_expenses_page.dart';

extension _TripExpensesPageBar on _TripExpensesPageState {
  PreferredSizeWidget _appBar(AppLocalizations l10n, bool it) => AppBar(
    backgroundColor: _TripExpensesPageState._background,
    scrolledUnderElevation: 0,
    surfaceTintColor: Colors.transparent,
    shadowColor: Colors.transparent,
    elevation: 0,
    foregroundColor: _TripExpensesPageState._cream,
    title: Text(
      amaterasuSpeseMockupEnabled ? l10n.speseTitle : l10n.budgetScreenTitle,
      style: const TextStyle(
        color: _TripExpensesPageState._cream,
        fontWeight: FontWeight.w700,
      ),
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
              color: _TripExpensesPageState._orange,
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
  );
}
