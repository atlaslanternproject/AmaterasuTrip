// Parte di SpeseV2ExpenseForm: Salva. Controlli, poi (giro 19, 2.1.6) la
// ricevuta scelta va nel Drive con il nome finale e solo dopo si crea la
// spesa con il suo link. I calcoli restano sul server (BudgetApi.create).

part of 'spese_v2_expense_form.dart';

extension _SpeseV2ExpenseSave on _FormState {
  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    final total = _total;
    final me = widget.api.currentUid;
    final participants = _shared ? _chosen.toList() : [me];
    final title = _title.text.trim().isEmpty && widget.quick
        ? l10n.speseQuickTitle
        : _title.text.trim();
    final problems = [
      if (total == null || total <= 0) l10n.speseErrorAmount,
      if (title.isEmpty) l10n.speseErrorName,
      if (participants.isEmpty) l10n.speseErrorPeople,
    ];
    Map<String, int>? shares;
    if (problems.isEmpty && _shared) {
      try {
        shares = speseV2Shares(
          mode: _mode,
          total: total!,
          participants: participants,
          values: {for (final uid in participants) uid: _typed(uid)},
        );
      } catch (_) {
        problems.add(l10n.speseErrorSplit);
      }
    }
    if (problems.isNotEmpty) return _set(() => _messages = problems);
    final drive = amaterasuDriveAlSalvataggioEnabled;
    _set(() {
      _saving = true;
      _messages = const [];
      if (drive && _receipt.files.isNotEmpty) {
        _savingLabel = l10n.driveSavingUpload;
      }
    });
    String? id;
    // Read at the call: the link of the receipt just uploaded is in _link.
    Future<void> create() async => id = await widget.api.create(
      title: title,
      expenseDate: widget.initialDate ?? DateTime.now(),
      category: _category,
      notes: '',
      shared: _shared,
      currency: widget.currency,
      minorUnits: total!,
      status: _status,
      participants: participants,
      customShares: shares,
      source: widget.source,
      link: _link.text.trim().isEmpty ? null : _link.text.trim(),
    );
    try {
      if (!drive) {
        await create();
      } else if (!await tripDriveUploadThenSave(
        context,
        tripId: widget.api.tripId,
        pending: _receipt,
        path: driveExpensesPath,
        date: widget.initialDate ?? DateTime.now(),
        title: title,
        addLink: (link) => _link.text = link,
        save: create,
        keyPrefix: 'spese-v2-drive',
      )) {
        return;
      }
      widget.onCreated?.call(id!);
      widget.onCreatedShared?.call(_shared);
      if (mounted) Navigator.pop(context, true);
    } catch (_) {
      if (mounted) _set(() => _messages = [l10n.speseSaveError]);
    } finally {
      if (mounted) {
        _set(() {
          _saving = false;
          _savingLabel = null;
        });
      }
    }
  }
}
