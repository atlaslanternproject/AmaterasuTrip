// Shopping e valigia nelle viste: come appare una voce da comprare (per
// chi, dove, budget stimato, prezzo reale, comprato) e una voce della
// valigia (per chi, quantità, messa in valigia), più la casella da spuntare.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/links/amaterasu_web_link.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_chip.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_entry.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_labels.dart';
import 'package:amaterasutrip/features/trips/shopping/models/trip_packing_item.dart';
import 'package:amaterasutrip/features/trips/shopping/models/trip_shopping_item.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_voto.dart';

TripSectionEntry tripShoppingEntry(
  BuildContext context,
  TripShoppingItem item,
  String Function(String uid) nameOf,
) {
  final l10n = AppLocalizations.of(context)!;
  String? money(int? minor, String? currency) =>
      minor == null || currency == null
      ? null
      : BudgetMoneyFormatter.format(minor, currency);
  final budget = money(
    item.estimatedCostMinorUnits,
    item.estimatedCostCurrency,
  );
  final price = money(item.actualCostMinorUnits, item.actualCostCurrency);
  final forUid = item.forUid;
  final recipients = [
    if (forUid != null) nameOf(forUid),
    ?item.forText,
  ].join(', ');
  final boughtBy = item.boughtByUid;
  return TripSectionEntry(
    id: item.id,
    icon: (amaterasuRoundedIconsEnabled
        ? Icons.shopping_bag_rounded
        : Icons.shopping_bag_outlined),
    title: item.name,
    subtitle: item.where,
    highlight: recipients.isEmpty ? null : l10n.shoppingForValue(recipients),
    inactive: item.bought,
    chips: [
      TripSectionChip(
        label: item.bought ? l10n.shoppingBought : l10n.shoppingToBuy,
        color: item.bought
            ? AmaterasuColors.success
            : AmaterasuColors.accentGold,
      ),
      if (item.priority case final priority?)
        amaterasuCardAzioniEnabled
            ? AmaterasuVoto(
                key: Key('shopping-priority-${item.id}'),
                level: priority,
              )
            : TripSectionChip(
                key: Key('shopping-priority-${item.id}'),
                label: priority,
                color: AmaterasuColors.accentFlame,
              ),
      for (final label in item.customCategories)
        TripSectionChip(
          label: label,
          color: AmaterasuColors.textSecondary,
          icon: Icons.label_outline_rounded,
        ),
    ],
    lines: [
      if (item.bought && boughtBy != null)
        TripSectionLine(
          (amaterasuRoundedIconsEnabled
              ? Icons.how_to_reg_rounded
              : Icons.how_to_reg_outlined),
          l10n.shoppingBoughtBy(nameOf(boughtBy)),
          key: Key('shopping-bought-by-${item.id}'),
        ),
      if (budget != null)
        TripSectionLine(
          (amaterasuRoundedIconsEnabled
              ? Icons.savings_rounded
              : Icons.savings_outlined),
          l10n.shoppingBudgetValue(budget),
          money: (item.estimatedCostMinorUnits!, item.estimatedCostCurrency!),
          moneyText: l10n.shoppingBudgetValue,
        ),
      if (price != null)
        TripSectionLine(
          (amaterasuRoundedIconsEnabled
              ? Icons.payments_rounded
              : Icons.payments_outlined),
          l10n.shoppingPriceValue(price),
          money: (item.actualCostMinorUnits!, item.actualCostCurrency!),
          moneyText: l10n.shoppingPriceValue,
        ),
      if (item.notes case final notes?)
        TripSectionLine(
          (amaterasuRoundedIconsEnabled
              ? Icons.notes_rounded
              : Icons.notes_outlined),
          notes,
        ),
    ],
    links: TripSectionLabels.usefulLinks(item.usefulLinks, l10n),
    // Giro 2: "Apri in Maps" for the shop, in place of the itinerary.
    maps: amaterasuRitocchiEnabled && (item.where ?? '').trim().isNotEmpty
        ? AmaterasuWebLink.directionsTo(item.where!.trim())
        : null,
  );
}

TripSectionEntry tripPackingEntry(
  BuildContext context,
  TripPackingItem item,
  String Function(String uid) nameOf,
) {
  final l10n = AppLocalizations.of(context)!;
  final person = item.personUid;
  final quantity = item.quantity;
  return TripSectionEntry(
    id: item.id,
    icon: (amaterasuRoundedIconsEnabled
        ? Icons.luggage_rounded
        : Icons.luggage_outlined),
    title: quantity == null || quantity == 1
        ? item.name
        : '${item.name} × $quantity',
    highlight: person == null
        ? l10n.packingForEveryone
        : l10n.shoppingForValue(nameOf(person)),
    inactive: item.packed,
    chips: [
      TripSectionChip(
        label: item.packed ? l10n.packingPacked : l10n.packingToPack,
        color: item.packed
            ? AmaterasuColors.success
            : AmaterasuColors.accentGold,
      ),
    ],
  );
}

/// "Comprato" / "In valigia" box in the big card.
class TripSectionDoneBox extends StatelessWidget {
  const TripSectionDoneBox({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) => Material(
    type: MaterialType.transparency,
    // Giro 2: an aligned switch, not a loose check box.
    child: amaterasuRitocchiEnabled
        ? SwitchListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            value: value,
            onChanged: (_) => onChanged(),
            title: Text(
              label,
              style: const TextStyle(color: AmaterasuColors.textPrimary),
            ),
          )
        : CheckboxListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            activeColor: AmaterasuColors.accentBudget,
            value: value,
            onChanged: (_) => onChanged(),
            title: Text(
              label,
              style: const TextStyle(
                color: AmaterasuColors.textPrimary,
                fontSize: AmaterasuTextSize.body,
              ),
            ),
          ),
  );
}
