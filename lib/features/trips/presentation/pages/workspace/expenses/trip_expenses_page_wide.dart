// Parte di trip_expenses_page.dart: le schede Gruppo / Personali e, con le
// Spese v2 sul computer, la pagina su due colonne (spese a sinistra, a
// schede o in tabella; budget e grafici nel pannello a destra). Ottavo
// giro, blocco F: i totali restano nella pagina e il pannello mostra solo
// la spesa scelta (senza spesa scelta, niente pannello).

// ignore_for_file: invalid_use_of_protected_member
part of 'trip_expenses_page.dart';

extension _TripExpensesPageStateWide on _TripExpensesPageState {
  /// Spese v2 accese e schermo da computer.
  bool _wide(BuildContext context) =>
      amaterasuSpeseV2Enabled &&
      MediaQuery.sizeOf(context).width >= AmaterasuLayout.desktopFrom;

  Widget _kindTabs(bool it) {
    // Settimo giro, blocco B: the switch is in the Filtri row at the top.
    if (amaterasuPiuFiltriEnabled) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.all(AmaterasuSpacing.legacy5),
      decoration: BoxDecoration(
        color: AmaterasuColors.surfaceRaised,
        borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
      ),
      child: Row(
        children: [
          _tab(
            label: budgetL10n(it).btPageShared,
            icon: (amaterasuRoundedIconsEnabled
                ? Icons.groups_rounded
                : Icons.groups_outlined),
            selected: !_showPersonal,
            onTap: () => _showKind(false),
          ),
          _tab(
            label: budgetL10n(it).btPagePersonal,
            icon: Icons.lock_outline_rounded,
            selected: _showPersonal,
            onTap: () => _showKind(true),
          ),
        ],
      ),
    );
  }

  Widget _wideBody(bool it, String currency) {
    final l10n = AppLocalizations.of(context)!;
    final shown = _displayCurrency ?? currency;
    final only =
        amaterasuPannelloAggiungeEnabled && amaterasuSpeseMockupEnabled;
    final sheet = only ? _expenseSheet(shown) : null;
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth:
              AmaterasuLayout.wideMaxWidth + AmaterasuLayout.infoPanelWidth,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView(
                key: const Key('spese-v2-wide-list'),
                // Settimo giro, blocco C: the 16 px edge of the header.
                padding: const EdgeInsets.fromLTRB(
                  amaterasuMarginiEnabled
                      ? AmaterasuSpacing.md
                      : AmaterasuSpacing.lg,
                  AmaterasuSpacing.sm2,
                  0,
                  AmaterasuSpacing.xl,
                ),
                children: [
                  if (!amaterasuSpeseMockupEnabled) ...[
                    PersonalTripBudgetCard(
                      api: _api,
                      defaultCurrency: currency,
                      displayCurrency: shown,
                    ),
                    const SizedBox(height: AmaterasuSpacing.md),
                    BudgetUserSettlementSummary(
                      api: _api,
                      displayCurrency: shown,
                    ),
                    const SizedBox(height: AmaterasuSpacing.lg),
                  ],
                  _kindTabs(it),
                  const SizedBox(height: AmaterasuSpacing.lg),
                  if (only) ...[
                    _situationTiles(shown),
                    const SizedBox(height: AmaterasuSpacing.md),
                    ..._budgetBlocks(currency, shown),
                    const SizedBox(height: AmaterasuSpacing.lg),
                  ],
                  Row(
                    children: [
                      Expanded(
                        child: _sectionHeading(
                          budgetL10n(it).btPageTripExpenseList,
                          Icons.receipt_long_rounded,
                        ),
                      ),
                      // Giro 20 (S44): the Card / Elenco choice of the
                      // other pages.
                      if (amaterasuPuntiMinoriEnabled)
                        TripSectionSegments<bool>(
                          keyPrefix: 'spese-v2-view',
                          values: const [false, true],
                          codeOf: (table) => table ? 'list' : 'cards',
                          labelOf: (table) => table
                              ? l10n.sectionsViewList
                              : l10n.sectionsViewCards,
                          iconOf: (table) => table
                              ? Icons.view_list_rounded
                              : Icons.grid_view_rounded,
                          selected: _table,
                          onChanged: (table) => setState(() => _table = table),
                        )
                      else
                        AmaterasuButton.tertiary(
                          key: const Key('spese-v2-table-switch'),
                          label: _table
                              ? l10n.speseViewCards
                              : l10n.speseViewTable,
                          icon: _table
                              ? Icons.view_agenda_rounded
                              : Icons.table_rows_rounded,
                          onPressed: () => setState(() => _table = !_table),
                        ),
                    ],
                  ),
                  StreamBuilder<Map<String, String>>(
                    stream: _api.budgetCategories(),
                    builder: (context, categories) => _table
                        ? SpeseV2ExpenseTable(
                            api: _api,
                            private: _showPersonal,
                            filters: _filters,
                            categoryNames: categories.data ?? const {},
                            onPick: amaterasuSpeseMockupEnabled
                                ? _pickExpense
                                : null,
                            pickedId: _pickedId,
                          )
                        : BudgetExpenseList(
                            api: _api,
                            private: _showPersonal,
                            displayCurrency: shown,
                            filters: _filters,
                            categoryNames: categories.data ?? const {},
                            onAdd: () => _addExpense(currency),
                          ),
                  ),
                ],
              ),
            ),
            if (!only || sheet != null) ...[
              const SizedBox(width: AmaterasuSpacing.lg),
              SizedBox(
                width: AmaterasuLayout.infoPanelWidth,
                child: ListView(
                  key: const Key('spese-v2-wide-charts'),
                  padding: const EdgeInsets.fromLTRB(
                    0,
                    AmaterasuSpacing.sm2,
                    AmaterasuSpacing.lg,
                    AmaterasuSpacing.xl,
                  ),
                  children: only
                      ? [?sheet]
                      : amaterasuSpeseMockupEnabled
                      ? [
                          ?_expenseSheet(shown),
                          _situationTiles(shown),
                          const SizedBox(height: AmaterasuSpacing.md),
                          ..._budgetBlocks(currency, shown),
                        ]
                      : [
                          BudgetCategoryDashboard(
                            personal: _showPersonal,
                            api: _api,
                            mainCurrency: currency,
                            displayCurrency: shown,
                            filters: _filters,
                            onFiltersChanged: (value) =>
                                setState(() => _filters = value),
                          ),
                        ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
