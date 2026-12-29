// Parte di budget_category_dashboard.dart: sezione di riepilogo
// con totali, grafici e filtri.

// ignore_for_file: invalid_use_of_protected_member
part of 'budget_category_dashboard.dart';

extension _BudgetCategoryDashboardStateSummary
    on _BudgetCategoryDashboardState {
  // TODO(audit): metodo unico di ~321 righe: dividerlo in widget (totali, grafici, filtri).
  Widget _summary(
    BuildContext context,
    List<QueryDocumentSnapshot<Map<String, dynamic>>> docs,
    String target,
    Map<String, BudgetFxQuote?> quotes,
    Map<String, String> custom,
    AppLocalizations l10n,
    bool it,
  ) {
    // Same totals as before, from the shared module (tappa 3b).
    final r = BudgetCategoryTotals.compute(
      docs,
      target,
      quotes,
      widget.api.currentUid,
    );
    final totals = r.totals;
    final excluded = r.excluded;
    final observations = r.observations;
    final total = r.total;
    final paid = r.paid;
    final converted = r.converted;
    final excludedCount = r.excludedCount;
    final myShare = r.myShare;
    final myAdvances = r.myAdvances;
    final people = r.people;
    final daily = r.daily;
    final mostRecentTitle = r.mostRecentTitle;
    final ordered = totals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final partial = excludedCount > 0;
    final long = BudgetTrend.from(daily).monthly;
    final trend = BudgetTrend.from(daily, daily: long && _trendDaily);
    String categoryLabel(String key) =>
        custom[key] ?? BudgetCategoryPicker.label(key, it);
    final hasExpenses = docs.isNotEmpty;
    // Quinto giro (blocco A): the items behind a number, on tap.
    VoidCallback? explain(String label, int Function(BudgetTotalsLine) of) =>
        amaterasuSoldiEnabled && converted > 0
        ? () => showSoldiExplain(
            context,
            label: label,
            items: [
              for (final line in r.lines)
                if (of(line) != 0) (line.title, of(line)),
            ],
            total: r.lines.fold(0, (acc, line) => acc + of(line)),
            currency: target,
          )
        : null;
    final primaryLabel = _chartPersonal
        ? l10n.b6PersonalTotal
        : (amaterasuSoldiEnabled ? l10n.soldiMyShareGroup : l10n.b6MyShare);
    final visiblePrimary = converted == 0 && hasExpenses
        ? '— ${amaterasuPuntiMinoriEnabled ? amaterasuCurrencySymbol(target) : target}'
        : _money(_chartPersonal ? total : myShare, target);
    final visiblePaid = converted == 0 && hasExpenses
        ? '—'
        : _money(paid, target);
    final visibleRemaining = converted == 0 && hasExpenses
        ? '—'
        : _money(total - paid, target);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AmaterasuSpacing.legacy18),
          decoration: BoxDecoration(
            color: AmaterasuColors.surfaceTooltip,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AmaterasuColors.borderStrong),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              budgetInfoLabel(
                primaryLabel,
                _chartPersonal ? null : l10n.budgetMyShareInfo,
                const TextStyle(
                  color: _BudgetCategoryDashboardState._muted,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: AmaterasuSpacing.legacy6),
              _tappable(
                explain(
                  primaryLabel,
                  (line) => _chartPersonal ? line.total : line.myShare,
                ),
                Text(
                  visiblePrimary,
                  style: const TextStyle(
                    color: _BudgetCategoryDashboardState._cream,
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                l10n,
              ),
              if (partial)
                Padding(
                  padding: const EdgeInsets.only(top: AmaterasuSpacing.sm),
                  child: Text(
                    l10n.b6PartialTotal,
                    style: const TextStyle(
                      color: _BudgetCategoryDashboardState._gold,
                      fontSize: 12,
                    ),
                  ),
                ),
              const SizedBox(height: AmaterasuSpacing.sm),
              Text(
                '${l10n.b6ExpenseCount}: ${docs.length}',
                style: const TextStyle(
                  color: _BudgetCategoryDashboardState._muted,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AmaterasuSpacing.sm2),
        _metricsWrap([
          if (!_chartPersonal && people.isNotEmpty)
            _overviewMetric(
              l10n.b6GroupTotal,
              _money(total, target),
              info: l10n.budgetGroupTotalInfo,
              onTap: explain(l10n.b6GroupTotal, (line) => line.total),
            ),
          _overviewMetric(
            budgetL10n(it).btDashMyAdvances,
            converted == 0 && hasExpenses
                ? '— ${amaterasuPuntiMinoriEnabled ? amaterasuCurrencySymbol(target) : target}'
                : _money(myAdvances, target),
            info: l10n.budgetIPaidInfo,
            onTap: explain(
              budgetL10n(it).btDashMyAdvances,
              (line) => line.myAdvance,
            ),
            below: amaterasuSoldiEnabled && !_chartPersonal
                ? SoldiReturnedLine(
                    summary: widget.api.spendingSummary,
                    currency: target,
                  )
                : null,
          ),
          // Ottavo giro, blocco H: not twice the same amount in a row.
          if (!amaterasuUnaVoltaEnabled ||
              visiblePaid != _money(myAdvances, target))
            _overviewMetric(
              l10n.b6PaidToSuppliers,
              visiblePaid,
              onTap: explain(l10n.b6PaidToSuppliers, (line) => line.advances),
            ),
          _overviewMetric(
            amaterasuBugStatiEnabled
                ? l10n.b6OutstandingSuppliersV2
                : l10n.b6OutstandingSuppliers,
            visibleRemaining,
            accent: true,
          ),
        ]),
        if (mostRecentTitle != null && mostRecentTitle.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: AmaterasuSpacing.sm2),
            child: Text(
              '${l10n.b6LatestExpense}: $mostRecentTitle',
              style: const TextStyle(
                color: _BudgetCategoryDashboardState._muted,
                fontSize: 12,
              ),
            ),
          ),
        const Divider(height: 30),
        // Nono giro, blocco A (G18): expenses outside the trip dates.
        if (amaterasuDatiGiustiEnabled)
          SpeseV2OutsideDates(docs: docs, range: widget.api.tripRange),
        // Spese v2: media al giorno ("Il mio" o "Del gruppo").
        if (amaterasuSpeseV2Enabled && converted > 0)
          FutureBuilder<int?>(
            future: widget.api.tripDays,
            builder: (context, days) => FutureBuilder<Map<String, String>>(
              future: widget.api.travelerNameMap,
              builder: (context, names) => SpeseV2DailyAverage(
                daily: daily,
                total: total,
                myShare: myShare,
                currency: target,
                personal: _chartPersonal,
                tripDays: days.data,
                alone: amaterasuPuntiMinoriEnabled && names.data?.length == 1,
              ),
            ),
          ),
        if (ordered.isEmpty)
          Text(
            l10n.b6NoExpenses,
            style: const TextStyle(color: _BudgetCategoryDashboardState._muted),
          ),
        // B8.5: real charts built from the same converted totals.
        if (ordered.isNotEmpty && total > 0) ...[
          Text(
            l10n.b85CategoryChart,
            style: const TextStyle(
              color: _BudgetCategoryDashboardState._cream,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.sm),
          BudgetCategoryChart(
            key: const Key('b85-category-chart'),
            values: [for (final entry in ordered) entry.value],
            labels: [for (final entry in ordered) categoryLabel(entry.key)],
            currency: target,
          ),
          const SizedBox(height: AmaterasuSpacing.legacy14),
        ],
        for (final (index, entry) in ordered.indexed) ...[
          Row(
            children: [
              Container(
                width: 10,
                height: 10,
                margin: const EdgeInsets.only(right: AmaterasuSpacing.sm),
                decoration: BoxDecoration(
                  color: BudgetChartPalette.at(index),
                  shape: BoxShape.circle,
                ),
              ),
              Expanded(
                child: Text(
                  categoryLabel(entry.key),
                  style: const TextStyle(
                    color: _BudgetCategoryDashboardState._cream,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                _money(entry.value, target),
                style: const TextStyle(
                  color: _BudgetCategoryDashboardState._gold,
                ),
              ),
            ],
          ),
          const SizedBox(height: AmaterasuSpacing.legacy7),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: total > 0 ? (entry.value / total).clamp(0.0, 1.0) : 0,
              minHeight: 8,
              backgroundColor: AmaterasuColors.borderTrack,
              color: BudgetChartPalette.at(index),
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.legacy13),
        ],
        BudgetPlanBlock(
          api: widget.api,
          personal: _chartPersonal,
          spent: totals,
          target: target,
          partial: partial,
          labelOf: categoryLabel,
          categories: [...BudgetCategoryPicker.builtIn, ...custom.keys],
        ),
        if (trend.points.isNotEmpty && total > 0) ...[
          const SizedBox(height: AmaterasuSpacing.legacy10),
          Text(
            l10n.b85TrendChart,
            style: const TextStyle(
              color: _BudgetCategoryDashboardState._cream,
              fontWeight: FontWeight.w700,
            ),
          ),
          // Settimo giro (P42): one switch that says what is shown.
          if (amaterasuModuliAllineatiEnabled && long)
            Padding(
              padding: const EdgeInsets.only(top: AmaterasuSpacing.sm),
              child: BudgetTrendSwitchV2(
                monthly: !_trendDaily,
                onChanged: (monthly) => setState(() => _trendDaily = !monthly),
              ),
            )
          else
            Text(
              trend.monthly ? l10n.b85TrendByMonth : l10n.b85TrendByDay,
              style: const TextStyle(
                color: _BudgetCategoryDashboardState._muted,
                fontSize: 12,
              ),
            ),
          if (long && !amaterasuModuliAllineatiEnabled)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                key: const Key('budget-trend-switch'),
                onPressed: () => setState(() => _trendDaily = !_trendDaily),
                child: Text(
                  _trendDaily ? l10n.budgetTrendByMonth : l10n.budgetTrendByDay,
                ),
              ),
            ),
          const SizedBox(height: AmaterasuSpacing.legacy10),
          BudgetTrendChart(
            key: const Key('b85-trend-chart'),
            trend: trend,
            currency: target,
          ),
          if (amaterasuModuliAllineatiEnabled)
            BudgetTrendPeak(trend: trend, currency: target),
        ],
        if (partial && ordered.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: AmaterasuSpacing.sm),
            child: Text(
              l10n.b85ChartsExcludeMissingRates,
              style: const TextStyle(
                color: _BudgetCategoryDashboardState._gold,
                fontSize: 12,
              ),
            ),
          ),
        if (observations.isNotEmpty) ...[
          const SizedBox(height: AmaterasuSpacing.sm),
          ExpansionTile(
            tilePadding: EdgeInsets.zero,
            childrenPadding: EdgeInsets.zero,
            collapsedIconColor: _BudgetCategoryDashboardState._gold,
            iconColor: _BudgetCategoryDashboardState._gold,
            title: Text(
              amaterasuPiccoliEnabled
                  ? l10n.b6RateSourceCount(observations.length)
                  : l10n.b6RateSource,
              style: const TextStyle(
                color: _BudgetCategoryDashboardState._muted,
                fontSize: 12,
              ),
            ),
            children: [
              for (final entry in observations.entries)
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '${entry.key}: ${entry.value}',
                    style: const TextStyle(
                      color: _BudgetCategoryDashboardState._muted,
                      fontSize: 12,
                    ),
                  ),
                ),
              const SizedBox(height: AmaterasuSpacing.legacy6),
              Text(
                l10n.b6RateDoesNotChangeDebts,
                style: const TextStyle(
                  color: _BudgetCategoryDashboardState._muted,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
        if (excluded.isNotEmpty) ...[
          const Divider(height: 24),
          Text(
            l10n.b6MissingRate,
            style: const TextStyle(
              color: _BudgetCategoryDashboardState._gold,
              fontSize: 12,
            ),
          ),
          for (final entry in excluded.entries)
            Text(
              '${entry.key}: ${_money(entry.value, entry.key)}',
              style: const TextStyle(
                color: _BudgetCategoryDashboardState._gold,
                fontSize: 12,
              ),
            ),
          Text(
            '$excludedCount ${l10n.b6ExcludedCount}',
            style: const TextStyle(
              color: _BudgetCategoryDashboardState._muted,
              fontSize: 12,
            ),
          ),
        ],
      ],
    );
  }
}
