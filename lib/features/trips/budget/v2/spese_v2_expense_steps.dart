// Parte di SpeseV2ExpenseForm: i passi del popup (Quanto e cosa, Chi ha
// pagato, Come si divide, Controlla e salva) e il passo unico della Spesa
// veloce. Giro 14: spazi standard (AmaterasuBlockStack), riepilogo con un
// dato per riga e importi nel formato dell'app.

part of 'spese_v2_expense_form.dart';

extension _Steps on _FormState {
  Widget _amountField(AppLocalizations l10n) => TextField(
    key: const Key('spese-v2-amount'),
    controller: _amount,
    keyboardType: const TextInputType.numberWithOptions(decimal: true),
    decoration: InputDecoration(
      labelText: l10n.speseAmount,
      suffixText: widget.currency,
    ),
  );

  String _money(int minor) =>
      BudgetMoneyFormatter.format(minor, widget.currency);

  Widget _quickStep(AppLocalizations l10n) => AmaterasuBlockStack(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      _amountField(l10n),
      TextField(
        key: const Key('spese-v2-title'),
        controller: _title,
        decoration: InputDecoration(labelText: l10n.speseName),
      ),
      Text(l10n.speseQuickHint),
    ],
  );

  Widget _whatStep(AppLocalizations l10n) => AmaterasuBlockStack(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      _amountField(l10n),
      TextField(
        key: const Key('spese-v2-title'),
        controller: _title,
        decoration: InputDecoration(labelText: l10n.speseName),
      ),
      TripSectionDayButton(
        fieldKey: 'spese-v2-date',
        label: l10n.speseTableDate,
        value: _date,
        onChanged: (d) => _set(() => _date = DateUtils.dateOnly(d)),
      ),
      BudgetCategoryPicker(
        api: widget.api,
        selected: _category,
        enabled: !_saving,
        onChanged: (v) => _set(() => _category = v),
      ),
    ],
  );

  Widget _whoStep(AppLocalizations l10n) => AmaterasuBlockStack(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SegmentedButton<bool>(
        segments: [
          ButtonSegment(value: true, label: Text(l10n.speseGroup)),
          ButtonSegment(value: false, label: Text(l10n.speseMine)),
        ],
        selected: {_shared},
        onSelectionChanged: (v) => _set(() => _shared = v.first),
      ),
      Text(l10n.speseYouPaid),
      Wrap(
        spacing: AmaterasuSpacing.sm,
        runSpacing: AmaterasuSpacing.sm,
        children: [
          for (final (value, label) in [
            ('paid', l10n.speseAlreadyPaid),
            ('outstanding', l10n.speseToPay),
            ('planned', l10n.speseForeseen),
          ])
            ChoiceChip(
              key: Key('spese-v2-status-$value'),
              label: Text(label),
              selected: _status == value,
              onSelected: (_) => _set(() => _status = value),
            ),
        ],
      ),
    ],
  );

  Widget _splitStep(AppLocalizations l10n) {
    final preview = speseV2EqualPreview(_total ?? 0, _chosen.toList());
    return AmaterasuBlockStack(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: AmaterasuSpacing.sm,
          runSpacing: AmaterasuSpacing.sm,
          children: [
            for (final (mode, label) in [
              (SpeseV2SplitMode.equal, l10n.speseSplitEqual),
              (SpeseV2SplitMode.amounts, l10n.speseSplitAmounts),
              (SpeseV2SplitMode.percent, l10n.speseSplitPercent),
              (SpeseV2SplitMode.parts, l10n.speseSplitParts),
            ])
              ChoiceChip(
                key: Key('spese-v2-split-${mode.name}'),
                label: Text(label),
                selected: _mode == mode,
                onSelected: (_) => _set(() => _mode = mode),
              ),
          ],
        ),
        Text(l10n.speseWhoTakesPart),
        Column(
          children: [
            for (final p in _people)
              Row(
                children: [
                  Checkbox(
                    value: _chosen.contains(p['uid']),
                    onChanged: (v) => _set(
                      () => v == true
                          ? _chosen.add(p['uid']!)
                          : _chosen.remove(p['uid']),
                    ),
                  ),
                  Expanded(child: Text(p['name'] ?? '')),
                  if (_mode == SpeseV2SplitMode.equal &&
                      _chosen.contains(p['uid']))
                    Text(l10n.speseShareOf(_money(preview[p['uid']] ?? 0)))
                  else if (_mode != SpeseV2SplitMode.equal)
                    SizedBox.square(
                      dimension: AmaterasuSpacing.xxl * 2,
                      child: TextField(
                        controller: _valueOf(p['uid']!),
                        onChanged: (_) => _set(() {}),
                      ),
                    ),
                ],
              ),
          ],
        ),
      ],
    );
  }

  Widget _checkStep(AppLocalizations l10n) {
    final total = _total;
    final names = [
      for (final p in _people)
        if (!_shared || _chosen.contains(p['uid'])) p['name'] ?? '',
    ];
    final me = _people
        .where((p) => p['uid'] == widget.api.currentUid)
        .map((p) => p['name'] ?? '');
    final status = switch (_status) {
      'outstanding' => l10n.speseToPay,
      'planned' => l10n.speseForeseen,
      _ => l10n.speseAlreadyPaid,
    };
    return AmaterasuBlockStack(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          key: const Key('spese-v2-summary'),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final (key, label, value) in [
              ('name', l10n.speseName, _title.text.trim()),
              ('amount', l10n.speseAmount, total == null ? '' : _money(total)),
              ('date', l10n.speseTableDate, AmaterasuDates.day(context, _date)),
              (
                'category',
                l10n.speseCategory,
                BudgetCategoryPicker.label(_category, l10n.localeName == 'it'),
              ),
              (
                'kind',
                l10n.speseKind,
                _shared ? l10n.speseGroup : l10n.speseMine,
              ),
              (
                'people',
                l10n.speseWhoTakesPart,
                (_shared ? names : me).join(', '),
              ),
              ('status', l10n.speseStatus, status),
            ])
              SpeseV2SummaryLine(
                key: Key('spese-v2-summary-$key'),
                label: label,
                value: value,
              ),
          ],
        ),
        TextField(
          key: const Key('spese-v2-receipt'),
          controller: _link,
          keyboardType: TextInputType.url,
          decoration: InputDecoration(
            labelText: l10n.speseReceiptLink,
            helperText: l10n.speseReceiptHelp,
            helperMaxLines: 3,
          ),
        ),
        // Blocco H: la ricevuta va in <Cartella del viaggio>/Spese.
        TripDriveUploadButton(
          tripId: widget.api.tripId,
          keyPrefix: 'spese-v2-receipt',
          path: () => driveExpensesPath,
          date: () => _date,
          title: () => _title.text,
          onUploaded: (link) => _set(() => _link.text = link),
          // Giro 19: the file waits for Save; one receipt, file or link.
          pending: amaterasuDriveAlSalvataggioEnabled ? _receipt : null,
          canAdd: () => _link.text.trim().isEmpty && _receipt.files.isEmpty,
        ),
      ],
    );
  }
}
