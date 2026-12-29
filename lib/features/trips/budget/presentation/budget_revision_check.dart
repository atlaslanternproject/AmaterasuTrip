// Giro 20 (punto 32): controlli di "Modifica spesa". Dice cosa non torna
// (quote, chi ha pagato, stato) e, se ha pagato una persona sola,
// porta il suo importo al nuovo totale. Solo lettura dei numeri: i
// conti veri restano sul server.

import 'package:amaterasutrip/l10n/app_localizations.dart';

class BudgetRevisionCheck {
  const BudgetRevisionCheck._();

  /// La persona da aggiornare quando il totale passa da [oldTotal] a un
  /// altro valore: l'unica con un importo, e quell'importo era tutto.
  static String? singlePayer(Map<String, int?> payers, int oldTotal) {
    final paying = payers.entries.where((e) => (e.value ?? 0) != 0).toList();
    if (paying.length != 1 || paying.first.value != oldTotal) return null;
    return paying.first.key;
  }

  /// Il primo problema in parole semplici, o null se tutto torna.
  static String? problem({
    required AppLocalizations l10n,
    required int? total,
    required Map<String, int?> shares,
    required Map<String, int?> payers,
    required String status,
    required String Function(String uid) nameOf,
    required String Function(int minor) money,
  }) {
    if (total == null || total <= 0) return l10n.budgetRevisionBadTotal;
    final all = [...shares.entries, ...payers.entries];
    for (final entry in all) {
      final units = entry.value;
      if (units == null || units < 0) {
        return l10n.budgetRevisionBadAmount(nameOf(entry.key));
      }
    }
    for (final entry in all) {
      if (entry.value! > total) {
        return l10n.budgetRevisionOverTotal(nameOf(entry.key), money(total));
      }
    }
    final sharesSum = shares.values.fold<int>(0, (a, b) => a + b!);
    if (shares.isNotEmpty && sharesSum != total) {
      return l10n.budgetRevisionSharesOff(money(sharesSum), money(total));
    }
    final paid = payers.values.fold<int>(0, (a, b) => a + b!);
    if (paid > total) {
      return l10n.budgetRevisionPaidOver(money(paid), money(total));
    }
    return switch (status) {
      'planned' when paid != 0 => l10n.budgetRevisionPlannedPaid,
      'outstanding' when paid >= total => l10n.budgetRevisionOutstandingFull(
        money(total),
      ),
      'paid' when paid != total => l10n.budgetRevisionPaidShort(
        money(paid),
        money(total),
      ),
      'planned' || 'outstanding' || 'paid' => null,
      _ => l10n.budgetRevisionInvalid,
    };
  }
}
