// Parte di budget_revision_panel.dart: lettura degli importi
// e chiamate al server per proporre e decidere.

// ignore_for_file: invalid_use_of_protected_member
part of 'budget_revision_panel.dart';

extension _BudgetRevisionPanelStateActions on _BudgetRevisionPanelState {
  Map<String, dynamic> _map(dynamic raw) {
    return raw is Map ? Map<String, dynamic>.from(raw) : <String, dynamic>{};
  }

  int _units(dynamic raw) {
    final value = _map(raw)['minorUnits'];
    return value is int ? value : 0;
  }

  String _formatted(int minor, String currency) {
    return BudgetMoneyFormatter.format(
      minor,
      currency,
      // Giro 14: la virgola come nel resto dell'app (si legge anche il punto).
      decimalSeparator: ',',
      includeCurrency: false,
    );
  }

  int? _parse(String text, String currency) {
    try {
      return BudgetMoneyInput.parse(text, currency, allowZero: true);
    } on FormatException {
      return null;
    } on ArgumentError {
      return null;
    }
  }

  Future<void> _call(String name, Map<String, dynamic> payload) async {
    if (_busy) {
      return;
    }

    setState(() {
      _busy = true;
      _feedback = null;
    });

    try {
      await _functions.httpsCallable(name).call(payload);

      if (!mounted) {
        return;
      }

      setState(() {
        _feedback = AppLocalizations.of(context)!.budgetRevisionSent;
      });
    } on FirebaseFunctionsException catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _feedback = '${error.code}: ${error.message ?? ''}';
      });
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _feedback = error.toString();
      });
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _decide(String proposalId, bool approved) async {
    await _call('approveBudgetRevision', {
      'tripId': widget.api.tripId,
      'expenseId': widget.expenseId,
      'proposalId': proposalId,
      'approved': approved,
    });
  }

  /// Spese v2: 3 days passed (null) or the organiser decides.
  Future<void> _settle(String proposalId, bool? decision) async {
    await _call('settleBudgetRevision', {
      'tripId': widget.api.tripId,
      'expenseId': widget.expenseId,
      'proposalId': proposalId,
      'decision': ?decision,
    });
  }

  /// Giro 12 (A): "Ricevuta" for the creator or the organiser, never for
  /// Read only (TripCanGate on adding expenses).
  Widget _receipt(bool creator) => FutureBuilder<bool>(
    future: _owner,
    builder: (context, owner) => creator || owner.data == true
        ? TripCanGate(
            tripId: widget.api.tripId,
            action: TripAction.addExpense,
            child: BudgetExpenseReceipt(
              tripId: widget.api.tripId,
              expenseId: widget.expenseId,
              expense: widget.expense,
            ),
          )
        : const SizedBox.shrink(),
  );
}
