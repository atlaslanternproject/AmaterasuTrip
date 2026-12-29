// Parte di SpeseV2ExpenseForm: il passo "Come si divide" (uguale, importi,
// percentuali, parti) con chi partecipa; giro 20 (punto 31): nella
// divisione in % la casella ha il simbolo e una riga dice quanto manca.

part of 'spese_v2_expense_form.dart';

extension _SplitStep on _FormState {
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
        if (amaterasuModuliChiariEnabled && _percentLeft != null)
          Text(switch (_percentLeft!) {
            0 => l10n.speseSplitPercentDone,
            < 0 => l10n.speseSplitPercentOver(_percentText(-_percentLeft!)),
            _ => l10n.speseSplitPercentLeft(_percentText(_percentLeft!)),
          }, key: const Key('spese-v2-percent-left')),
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
                        key: Key('spese-v2-value-${p['uid']}'),
                        controller: _valueOf(p['uid']!),
                        onChanged: (_) => _set(() {}),
                        // Giro 20 (punto 31): the box says what it holds.
                        decoration:
                            amaterasuModuliChiariEnabled &&
                                _mode == SpeseV2SplitMode.percent
                            ? const InputDecoration(suffixText: '%')
                            : null,
                      ),
                    ),
                ],
              ),
          ],
        ),
      ],
    );
  }
}
