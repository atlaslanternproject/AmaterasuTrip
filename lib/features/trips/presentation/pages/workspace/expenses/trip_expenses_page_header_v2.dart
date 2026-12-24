// Parte di trip_expenses_page.dart (settimo giro, blocco B): la pagina Spese
// con l'intestazione comune delle sezioni ("Aggiungi spesa" in alto sul
// computer, "+" 60x60 in basso sul telefono) e una riga sotto con Filtri a
// sinistra e Condivise / Personali a destra, come la tavola SpeseHome.

// ignore_for_file: invalid_use_of_protected_member
part of 'trip_expenses_page.dart';

extension _TripExpensesPageHeaderV2 on _TripExpensesPageState {
  Future<void> _addNow() async => _addExpense(await _currency);

  // Giro 11 (G): "Solo lettura" adds no expenses.
  Widget? _fabV2(AppLocalizations l10n) => !amaterasuPiuFiltriEnabled
      ? null
      : TripCanGate.wrap(
          widget.tripId,
          TripAction.addExpense,
          amaterasuFloatingAdd(
            context,
            keyPrefix: 'expenses',
            label: l10n.budgetAddExpense,
            onAdd: _addNow,
          ),
        );

  Widget _kindSwitchV2(bool it) => TripSectionSegments<bool>(
    keyPrefix: 'expenses-kind',
    values: const [false, true],
    codeOf: (personal) => personal ? 'personal' : 'shared',
    labelOf: (personal) =>
        personal ? budgetL10n(it).btPagePersonal : budgetL10n(it).btPageShared,
    iconOf: (personal) =>
        personal ? Icons.lock_outline_rounded : Icons.groups_rounded,
    selected: _showPersonal,
    onChanged: (personal) => setState(() => _showPersonal = personal),
  );

  /// [body] under the common header and the Filtri row.
  Widget _withHeaderV2(AppLocalizations l10n, bool it, Widget body) {
    if (!amaterasuPiuFiltriEnabled) return body;
    return SafeArea(
      child: Column(
        children: [
          TripSectionHeader(
            tripId: widget.tripId,
            title: l10n.speseTitle,
            action: TripCanGate.wrap(
              widget.tripId,
              TripAction.addExpense,
              amaterasuHeaderAdd(
                context,
                keyPrefix: 'expenses',
                label: l10n.budgetAddExpense,
                onAdd: _addNow,
              ),
            ),
            actions: [
              TripExpensesExportButton(
                api: _api,
                onRefresh: _refresh,
                refreshLabel: budgetL10n(it).btPageRefresh,
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AmaterasuSpacing.md,
              0,
              AmaterasuSpacing.md,
              AmaterasuSpacing.sm2,
            ),
            // Lancio 2.0.0: the switch goes below only when "Filtri"
            // would not fit next to it (same row as the sections).
            child: AmaterasuFitRow(
              start: AmaterasuFilterBar(
                keyPrefix: 'expenses',
                activeCount: _activeFilters,
                onOpen: _openExpenseFilters,
                onClear: () =>
                    setState(() => _filters = const BudgetExpenseFilters()),
                padding: EdgeInsets.zero,
              ),
              end: _kindSwitchV2(it),
            ),
          ),
          Expanded(child: body),
        ],
      ),
    );
  }
}
