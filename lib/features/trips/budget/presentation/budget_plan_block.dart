// Riquadro "Budget per categoria" del cruscotto (Budget 2, punti 1-3,
// 1.109.0): previsto e speso per categoria nella valuta mostrata, barra,
// avviso nella pagina quando una categoria supera il previsto (nessuna
// notifica), "parziale" se mancano tassi. Il gruppo lo imposta solo
// l'organizzatore; il personale ognuno per sé. Solo confronto.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../calculations/budget_money_formatter.dart';
import '../data/budget_fx_service.dart';
import '../models/budget_plan.dart';
import 'budget_api.dart';
import 'budget_display_amount.dart';
import 'budget_plan_dialog.dart';

class BudgetPlanBlock extends StatelessWidget {
  const BudgetPlanBlock({
    super.key,
    required this.api,
    required this.personal,
    required this.spent,
    required this.target,
    required this.partial,
    required this.labelOf,
    required this.categories,
  });

  final BudgetApi api;
  final bool personal;

  /// Spent by category, already in [target] (the dashboard totals).
  final Map<String, int> spent;
  final String target;
  final bool partial;
  final String Function(String category) labelOf;

  /// Categories that can be planned (built-in and custom).
  final List<String> categories;

  static Future<double?> _rate(BudgetPlan plan, String target) async {
    if (plan.currency == target) return 1;
    final q = await budgetDisplayQuote(from: plan.currency, to: target);
    return q?.rate;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    String money(int v) => BudgetMoneyFormatter.format(v, target);
    return StreamBuilder<BudgetPlan?>(
      stream: api.watchBudgetPlan(personal: personal),
      builder: (context, snap) {
        final plan = snap.data;
        return FutureBuilder<bool>(
          future: personal ? Future.value(true) : api.isTripOwner(),
          builder: (context, owner) {
            final canEdit = owner.data ?? false;
            final edit = canEdit
                ? TextButton.icon(
                    key: const Key('budget-plan-edit'),
                    onPressed: () => showBudgetPlanDialog(
                      context,
                      api: api,
                      personal: personal,
                      initial: plan,
                      categories: categories,
                      labelOf: labelOf,
                    ),
                    icon: const Icon(
                      (amaterasuRoundedIconsEnabled
                          ? Icons.edit_rounded
                          : Icons.edit_outlined),
                      size: 18,
                    ),
                    label: Text(l10n.budgetPlanEdit),
                  )
                : null;
            if (plan == null || plan.categories.isEmpty) {
              return edit == null
                  ? const SizedBox.shrink()
                  : Align(alignment: Alignment.centerLeft, child: edit);
            }
            return FutureBuilder<double?>(
              future: _rate(plan, target),
              builder: (context, rate) {
                if (!rate.hasData &&
                    rate.connectionState != ConnectionState.done) {
                  return const SizedBox.shrink();
                }
                final r = rate.data;
                final rows = [
                  for (final e in plan.categories.entries)
                    BudgetPlanRow(
                      e.key,
                      r == null
                          ? 0
                          : BudgetFxService.convertMinor(
                                  e.value,
                                  plan.currency,
                                  target,
                                  BudgetFxQuote(
                                    base: plan.currency,
                                    quote: target,
                                    rate: r,
                                    observedDate: DateTime.now(),
                                    requestedDate: null,
                                    source: 'plan',
                                  ),
                                ) ??
                                (plan.currency == target ? e.value : 0),
                      spent[e.key] ?? 0,
                    ),
                ];
                final over = rows.where((x) => x.exceeded).length;
                return Column(
                  key: const Key('budget-plan'),
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            personal
                                ? l10n.budgetPlanPersonalTitle
                                : l10n.budgetPlanGroupTitle,
                            style: const TextStyle(
                              color: AmaterasuColors.textPrimary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        ?edit,
                      ],
                    ),
                    if (over > 0)
                      Container(
                        key: const Key('budget-plan-alert'),
                        width: double.infinity,
                        margin: const EdgeInsets.only(
                          top: AmaterasuSpacing.legacy6,
                          bottom: AmaterasuSpacing.legacy6,
                        ),
                        padding: const EdgeInsets.all(
                          AmaterasuSpacing.legacy10,
                        ),
                        decoration: BoxDecoration(
                          color: AmaterasuColors.error.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          l10n.budgetPlanOver(over),
                          style: const TextStyle(color: AmaterasuColors.error),
                        ),
                      ),
                    if (r == null || partial)
                      Text(
                        l10n.budgetPlanPartial,
                        style: const TextStyle(
                          color: AmaterasuColors.accentGold,
                          fontSize: 12,
                        ),
                      ),
                    for (final row in rows) ...[
                      const SizedBox(height: AmaterasuSpacing.sm),
                      Text(
                        '${labelOf(row.category)} · '
                        '${l10n.budgetPlanLine(money(row.spent), money(row.planned))}',
                        key: Key('budget-plan-${row.category}'),
                        style: TextStyle(
                          color: row.exceeded
                              ? AmaterasuColors.error
                              : AmaterasuColors.textSecondary,
                        ),
                      ),
                      if (row.exceeded)
                        Text(
                          l10n.budgetPlanOverBy(money(row.over)),
                          style: const TextStyle(
                            color: AmaterasuColors.error,
                            fontSize: 12,
                          ),
                        ),
                      const SizedBox(height: AmaterasuSpacing.xs),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: row.planned > 0
                              ? (row.spent / row.planned).clamp(0.0, 1.0)
                              : 0,
                          minHeight: 6,
                          backgroundColor: AmaterasuColors.borderTrack,
                          color: row.exceeded
                              ? AmaterasuColors.error
                              : AmaterasuColors.accentBudget,
                        ),
                      ),
                    ],
                    const SizedBox(height: AmaterasuSpacing.legacy14),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }
}
