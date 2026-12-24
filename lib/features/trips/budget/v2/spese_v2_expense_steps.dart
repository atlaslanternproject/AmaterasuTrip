// Parte di SpeseV2ExpenseForm: i passi del popup (Quanto e cosa, Chi ha
// pagato, Come si divide, Controlla e salva) e il passo unico della Spesa
// veloce. Parole semplici, testi in lib/l10n.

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

  Widget _quickStep(AppLocalizations l10n) => AmaterasuBlockStack(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      _amountField(l10n),
      TextField(
        key: const Key('spese-v2-title'),
        controller: _title,
        decoration: InputDecoration(labelText: l10n.speseName),
      ),
      const SizedBox(height: AmaterasuSpacing.sm2),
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
      const SizedBox(height: AmaterasuSpacing.sm2),
      BudgetCategoryPicker(
        api: widget.api,
        selected: _category,
        enabled: !_saving,
        onChanged: (v) => _set(() => _category = v),
      ),
    ],
  );

  Widget _whoStep(AppLocalizations l10n) => Column(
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
      const SizedBox(height: AmaterasuSpacing.sm2),
      Text(l10n.speseWhoPaid),
      Text(l10n.speseYouPaid),
      const SizedBox(height: AmaterasuSpacing.sm2),
      Wrap(
        spacing: AmaterasuSpacing.sm,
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.speseHowSplit),
        Wrap(
          spacing: AmaterasuSpacing.sm,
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
        const SizedBox(height: AmaterasuSpacing.sm),
        Text(l10n.speseWhoTakesPart),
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
              if (_mode == SpeseV2SplitMode.equal && _chosen.contains(p['uid']))
                Text(
                  l10n.speseShareOf(
                    BudgetMoneyInput.plainText(
                      preview[p['uid']] ?? 0,
                      widget.currency,
                    ),
                  ),
                )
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
    );
  }

  Widget _checkStep(AppLocalizations l10n) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(l10n.speseCheck),
      Text('${_title.text} · ${_amount.text} ${widget.currency}'),
      Text(BudgetCategoryPicker.label(_category, l10n.localeName == 'it')),
      TextField(
        key: const Key('spese-v2-receipt'),
        controller: _link,
        keyboardType: TextInputType.url,
        decoration: InputDecoration(labelText: l10n.speseReceipt),
      ),
      // Blocco H: la ricevuta va in <Cartella del viaggio>/Spese.
      TripDriveUploadButton(
        tripId: widget.api.tripId,
        keyPrefix: 'spese-v2-receipt',
        path: () => driveExpensesPath,
        date: () => widget.initialDate ?? DateTime.now(),
        title: () => _title.text,
        onUploaded: (link) => _set(() => _link.text = link),
      ),
    ],
  );
}
