// Lista delle spese raggruppate per giorno, con stato, categoria e importi.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_empty.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import 'budget_api.dart';
import 'budget_expense_filters.dart';
import 'budget_expense_details_dialog.dart';
import 'budget_display_amount.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_l10n.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_card_line.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_day_groups.dart';
import 'package:amaterasutrip/core/format/amaterasu_display_name.dart';

part 'budget_expense_list_labels.dart';

class BudgetExpenseList extends StatelessWidget {
  const BudgetExpenseList({
    super.key,
    required this.api,
    required this.private,
    required this.filters,
    required this.displayCurrency,
    this.categoryNames = const {},
    this.onAdd,
  });

  final BudgetApi api;
  final bool private;
  final BudgetExpenseFilters filters;
  final String displayCurrency;
  final Map<String, String> categoryNames;

  /// "Aggiungi spesa" of the empty state (A14); null: text only.
  final VoidCallback? onAdd;

  static const _cream = AmaterasuColors.textPrimary;
  static const _muted = AmaterasuColors.textSecondary;
  static const _gold = AmaterasuColors.accentGold;

  // TODO(audit): build di ~222 righe: valutare l'estrazione della riga spesa in un widget.
  @override
  Widget build(BuildContext context) {
    final it = Localizations.localeOf(context).languageCode == 'it';

    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: private ? api.privateExpenses() : api.sharedExpenses(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Padding(
            padding: const EdgeInsets.all(AmaterasuSpacing.md),
            child: Text(
              budgetL10n(it).btUnableToLoadExpenses,
              style: const TextStyle(color: _muted),
            ),
          );
        }

        if (!snapshot.hasData) {
          return const Padding(
            padding: EdgeInsets.all(AmaterasuSpacing.lg),
            child: Center(child: AmaterasuLoader()),
          );
        }

        final docs = snapshot.data!.docs
            .where((doc) => filters.matches(doc.data(), DateTime.now()))
            .toList();
        // B8.1.1: applicare un solo ordinamento, quello scelto.
        docs.sort((a, b) => filters.compare(a.data(), b.data()));

        if (docs.isEmpty && onAdd != null) {
          return SizedBox(
            height: 320,
            child: TripSectionEmpty(
              keyPrefix: 'budget',
              icon: (amaterasuRoundedIconsEnabled
                  ? Icons.receipt_long_rounded
                  : Icons.receipt_long_outlined),
              text: budgetL10n(it).btListNoExpensesToDisplay,
              addLabel: AppLocalizations.of(context)!.budgetAddExpense,
              onAdd: onAdd!,
            ),
          );
        }

        if (docs.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: AmaterasuSpacing.lg),
            child: Column(
              children: [
                const Icon(
                  (amaterasuRoundedIconsEnabled
                      ? Icons.receipt_long_rounded
                      : Icons.receipt_long_outlined),
                  size: 32,
                  color: _muted,
                ),
                const SizedBox(height: AmaterasuSpacing.legacy10),
                Text(
                  budgetL10n(it).btListNoExpensesToDisplay,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: _muted),
                ),
              ],
            ),
          );
        }

        final rows = [for (final d in docs) d.data()];
        return Column(
          children: [
            for (final (i, doc) in docs.indexed) ...[
              // Spese v2: le spese raggruppate per giorno (tavola SpeseHome).
              if (amaterasuSpeseV2Enabled &&
                  speseV2NewDay(rows, i, filters.sort))
                SpeseV2DayHeader(expense: rows[i]),
              Builder(
                builder: (context) {
                  final data = doc.data();

                  final raw = data['snapshot'];
                  if (raw is! Map) {
                    return const SizedBox.shrink();
                  }

                  final financial = Map<String, dynamic>.from(raw);
                  final rawTotal = financial['total'];
                  if (rawTotal is! Map) {
                    return const SizedBox.shrink();
                  }

                  final total = Map<String, dynamic>.from(rawTotal);
                  final units = total['minorUnits'] as int? ?? 0;
                  final currency = total['currency'] as String? ?? 'EUR';

                  final status = financial['status']?.toString() ?? '';

                  final category = data['category']?.toString() ?? 'other';

                  final rawTitle = amaterasuShownName(
                    (data['title']?.toString() ?? '').trim(),
                  );

                  final title = rawTitle.isNotEmpty
                      ? rawTitle
                      : (budgetL10n(it).btUntitledExpense);

                  final notes = (data['notes']?.toString() ?? '').trim();

                  final shares = financial['shares'] is Map
                      ? Map<String, dynamic>.from(financial['shares'] as Map)
                      : <String, dynamic>{};

                  return Card(
                    color: const Color(0xFF211815),
                    elevation: 0,
                    margin: const EdgeInsets.symmetric(
                      vertical: AmaterasuSpacing.legacy7,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(17),
                      side: const BorderSide(color: Color(0xFF543429)),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(17),
                      onTap: () => showDialog<void>(
                        context: context,
                        builder: (dialogContext) => BudgetExpenseDetailsDialog(
                          expense: data,
                          expenseId: doc.id,
                          api: api,
                          isPrivate: private,
                          displayCurrency: displayCurrency,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(AmaterasuSpacing.md),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 43,
                              height: 43,
                              decoration: BoxDecoration(
                                color: const Color(0xFF382820),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                _categoryIcon(category),
                                color: _gold,
                                size: 23,
                              ),
                            ),
                            const SizedBox(width: AmaterasuSpacing.legacy13),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    title,
                                    style: const TextStyle(
                                      color: _cream,
                                      fontSize: 17,
                                      // Settimo giro (M6): serif like the
                                      // titles of every other card.
                                      fontFamily:
                                          amaterasuModuliAllineatiEnabled
                                          ? AmaterasuFonts.title
                                          : null,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: AmaterasuSpacing.legacy5,
                                  ),
                                  // Spese v2, blocco H: "pagato da" e "tua parte".
                                  if (amaterasuSpeseV2Enabled)
                                    SpeseV2CardLine(
                                      api: api,
                                      data: data,
                                      category:
                                          categoryNames[category] ??
                                          _categoryLabel(category, it),
                                      private: private,
                                    )
                                  else
                                    Text(
                                      categoryNames[category] ??
                                          _categoryLabel(category, it),
                                      style: const TextStyle(
                                        color: _muted,
                                        fontSize: 13,
                                      ),
                                    ),
                                  const SizedBox(
                                    height: AmaterasuSpacing.legacy11,
                                  ),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 7,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    children: [
                                      BudgetDisplayAmount(
                                        expense: data,
                                        minorUnits: units,
                                        originalCurrency: currency,
                                        displayCurrency: displayCurrency,
                                      ),
                                      Container(
                                        key: Key('budget-kind-${doc.id}'),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: AmaterasuSpacing.legacy9,
                                          vertical: AmaterasuSpacing.legacy5,
                                        ),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: AmaterasuColors.borderStrong,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              private
                                                  ? Icons.lock_outline_rounded
                                                  : (amaterasuRoundedIconsEnabled
                                                        ? Icons.groups_rounded
                                                        : Icons
                                                              .groups_outlined),
                                              size: 14,
                                              color: _gold,
                                            ),
                                            const SizedBox(
                                              width: AmaterasuSpacing.xs,
                                            ),
                                            Text(
                                              private
                                                  ? AppLocalizations.of(
                                                      context,
                                                    )!.budgetKindPersonal
                                                  : AppLocalizations.of(
                                                      context,
                                                    )!.budgetKindGroup,
                                              style: const TextStyle(
                                                color: _cream,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: AmaterasuSpacing.legacy9,
                                          vertical: AmaterasuSpacing.legacy5,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF3A2C26),
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Text(
                                          _statusLabel(status, it),
                                          style: const TextStyle(
                                            color: _cream,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                      if (!private)
                                        Text(
                                          budgetL10n(
                                            it,
                                          ).btListTravelers(shares.length),
                                          style: const TextStyle(
                                            color: _muted,
                                            fontSize: 12,
                                          ),
                                        ),
                                      if (notes.isNotEmpty)
                                        const Tooltip(
                                          message: 'Note',
                                          child: Icon(
                                            (amaterasuRoundedIconsEnabled
                                                ? Icons.notes_rounded
                                                : Icons.notes_outlined),
                                            color: _muted,
                                            size: 17,
                                          ),
                                        ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: AmaterasuSpacing.legacy6),
                            const Icon(
                              Icons.chevron_right_rounded,
                              color: _gold,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ],
        );
      },
    );
  }
}
