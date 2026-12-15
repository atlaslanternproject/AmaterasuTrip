// Spese v2, regola dei 3 giorni (decisione del 15/12/2026): sotto una
// modifica in attesa dice quando vale da sola; dopo 3 giorni chiunque del
// viaggio la applica, prima decide solo l'organizzatore (Applica ora /
// Rifiuta). Chiama settleBudgetRevision: funziona dopo il deploy.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/features/trips/budget/policies/expense_revision_auto_apply_policy.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class SpeseV2RevisionRule extends StatelessWidget {
  const SpeseV2RevisionRule({
    super.key,
    required this.proposedAt,
    required this.now,
    required this.owner,
    required this.busy,
    required this.onSettle,
  });

  final DateTime? proposedAt;
  final DateTime now;
  final bool owner;
  final bool busy;

  /// null: apply after 3 days; true / false: the organiser decides.
  final ValueChanged<bool?> onSettle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final at = proposedAt;
    if (at == null) return const SizedBox.shrink();
    final due =
        ExpenseRevisionAutoApplyPolicy.outcome(
          proposedAt: at,
          now: now,
          rejectedBy: false,
        ) ==
        ExpenseRevisionOutcome.applied;
    final left = at
        .add(const Duration(days: ExpenseRevisionAutoApplyPolicy.days))
        .difference(now);
    final days = (left.inHours / 24).ceil().clamp(1, 3);
    return Column(
      key: const Key('spese-v2-revision-rule'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          due ? l10n.speseRevisionDue : l10n.speseRevisionIn(days),
          style: const TextStyle(color: AmaterasuColors.textSecondary),
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        Wrap(
          spacing: AmaterasuSpacing.sm,
          runSpacing: AmaterasuSpacing.sm,
          children: [
            if (due)
              AmaterasuButton.primary(
                key: const Key('spese-v2-revision-apply'),
                label: l10n.speseRevisionApply,
                onPressed: busy ? null : () => onSettle(null),
              )
            else if (owner) ...[
              AmaterasuButton.secondary(
                key: const Key('spese-v2-revision-owner-reject'),
                label: l10n.speseRevisionReject,
                onPressed: busy ? null : () => onSettle(false),
              ),
              AmaterasuButton.primary(
                key: const Key('spese-v2-revision-owner-apply'),
                label: l10n.speseRevisionApplyNow,
                onPressed: busy ? null : () => onSettle(true),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
