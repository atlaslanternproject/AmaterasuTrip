// Parte di budget_history_view.dart: frase e icona di ogni operazione,
// con i nomi al posto degli identificativi.

part of 'budget_history_view.dart';

/// Sentence describing one operation, with names instead of internal IDs.
String budgetHistoryText(
  BudgetHistoryEvent event,
  AppLocalizations l10n,
  String Function(String? uid) nameOf,
) {
  final actor = nameOf(event.actorUid);
  final other = nameOf(event.counterpartUid);
  switch (event.type) {
    case 'created':
      return l10n.b86EvCreated(actor);
    case 'revised':
      return l10n.b86EvRevised(actor, '${event.version ?? '—'}');
    case 'reimbursementRequested':
      return l10n.b86EvRefundRequested(actor, other);
    case 'reimbursementConfirmed':
      return l10n.b86EvRefundConfirmed(actor, other);
    case 'reimbursementRejected':
      return l10n.b86EvRefundRejected(actor, other);
    case 'debtClosed':
      return l10n.b86EvDebtClosed(actor, other);
    case 'paymentDeclared':
      return l10n.btHistPaymentDeclared(actor, other);
    case 'paymentVoided':
      return l10n.btHistPaymentVoided(actor, other);
    case 'cancellationRequested':
      return l10n.b86EvCancelRequested(actor);
    case 'cancellationApproved':
      return l10n.b86EvCancelApproved(actor);
    case 'cancellationRejected':
      return l10n.b86EvCancelRejected(actor);
    case 'cancelled':
      return l10n.b86EvCancelled(actor);
    case 'rateChanged':
      return l10n.b86EvRateChanged(actor, '${event.rate ?? '—'}');
    case 'receiptAdded':
      return l10n.budgetHistReceiptAdded(actor);
    case 'receiptRemoved':
      return l10n.budgetHistReceiptRemoved(actor);
    default:
      return l10n.b86EvUnknown;
  }
}

IconData budgetHistoryIcon(String type) {
  switch (type) {
    case 'created':
      return (amaterasuRoundedIconsEnabled
          ? Icons.add_circle_rounded
          : Icons.add_circle_outline);
    case 'revised':
      return (amaterasuRoundedIconsEnabled
          ? Icons.edit_rounded
          : Icons.edit_outlined);
    case 'reimbursementRequested':
      return (amaterasuRoundedIconsEnabled
          ? Icons.payments_rounded
          : Icons.payments_outlined);
    case 'reimbursementConfirmed':
      return (amaterasuRoundedIconsEnabled
          ? Icons.check_circle_rounded
          : Icons.check_circle_outline);
    case 'reimbursementRejected':
    case 'cancellationRejected':
      return (amaterasuRoundedIconsEnabled
          ? Icons.cancel_rounded
          : Icons.cancel_outlined);
    case 'debtClosed':
      return (amaterasuRoundedIconsEnabled
          ? Icons.task_alt_rounded
          : Icons.task_alt_outlined);
    case 'paymentDeclared':
      return (amaterasuRoundedIconsEnabled
          ? Icons.price_check_rounded
          : Icons.price_check_outlined);
    case 'paymentVoided':
      return (amaterasuRoundedIconsEnabled
          ? Icons.undo_rounded
          : Icons.undo_outlined);
    case 'cancellationRequested':
    case 'cancellationApproved':
    case 'cancelled':
      return (amaterasuRoundedIconsEnabled
          ? Icons.block_rounded
          : Icons.block_outlined);
    case 'receiptAdded':
    case 'receiptRemoved':
      return (amaterasuRoundedIconsEnabled
          ? Icons.receipt_long_rounded
          : Icons.receipt_long_outlined);
    case 'rateChanged':
      return (amaterasuRoundedIconsEnabled
          ? Icons.currency_exchange_rounded
          : Icons.currency_exchange);
    default:
      return (amaterasuRoundedIconsEnabled
          ? Icons.history_rounded
          : Icons.history);
  }
}
