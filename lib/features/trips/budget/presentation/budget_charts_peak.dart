// Parte di budget_charts.dart (settimo giro, blocco A, punto P42): sotto il
// grafico dell'andamento, la riga con il valore più alto e il suo periodo,
// così il grafico dice anche un numero.

part of 'budget_charts.dart';

/// "Il più alto: 1.240 € (ago 2027)".
class BudgetTrendPeak extends StatelessWidget {
  const BudgetTrendPeak({
    super.key,
    required this.trend,
    required this.currency,
  });

  final BudgetTrend trend;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final points = trend.points.where((p) => p.minorUnits > 0).toList();
    if (points.isEmpty) return const SizedBox.shrink();
    final peak = points.reduce((a, b) => b.minorUnits > a.minorUnits ? b : a);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final label = trend.monthly
        ? intl.DateFormat.yMMM(locale).format(peak.period)
        : intl.DateFormat.MMMd(locale).format(peak.period);
    return Text(
      AppLocalizations.of(
        context,
      )!.budgetTrendPeak(_money(peak.minorUnits, currency), label),
      key: const Key('budget-trend-peak'),
      style: const TextStyle(
        color: BudgetChartPalette.muted,
        fontSize: AmaterasuTextSize.label,
      ),
    );
  }
}
