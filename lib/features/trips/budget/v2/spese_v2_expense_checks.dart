// Parte di SpeseV2ExpenseForm (giro 20, punti 28, 29 e 31): cosa manca in
// ogni passo (Avanti si ferma lì e lo dice), i problemi ancora veri (gli
// altri spariscono subito) e, nella divisione in %, quanto manca a 100.

part of 'spese_v2_expense_form.dart';

extension _Checks on _FormState {
  List<String> get _who => _shared ? _chosen.toList() : [widget.api.currentUid];

  String? _amountProblem(AppLocalizations l10n) {
    final total = _total;
    return total == null || total <= 0 ? l10n.speseErrorAmount : null;
  }

  String? _splitProblem(AppLocalizations l10n) {
    final total = _total;
    if (!_shared || total == null || total <= 0 || _who.isEmpty) return null;
    try {
      speseV2Shares(
        mode: _mode,
        total: total,
        participants: _who,
        values: {for (final uid in _who) uid: _typed(uid)},
      );
      return null;
    } catch (_) {
      return l10n.speseErrorSplit;
    }
  }

  /// What is missing on [step] of the full form; null: Avanti goes on.
  String? _missingAt(int step, AppLocalizations l10n) {
    if (widget.quick) return null;
    final split = _shared ? 2 : -1;
    if (step == 0) {
      return _amountProblem(l10n) ??
          (_title.text.trim().isEmpty ? l10n.speseErrorName : null);
    }
    if (step == 1 && _who.isEmpty) return l10n.speseErrorPeople;
    if (step == split) return _splitProblem(l10n);
    return null;
  }

  /// The red messages still true now.
  List<String> _stillTrue(AppLocalizations l10n) {
    if (!amaterasuModuliChiariEnabled) return _messages;
    final now = {
      ?_amountProblem(l10n),
      if (_title.text.trim().isEmpty && !widget.quick) l10n.speseErrorName,
      if (_who.isEmpty) l10n.speseErrorPeople,
      ?_splitProblem(l10n),
    };
    return [
      for (final m in _messages)
        if (now.contains(m) || !_known(m, l10n)) m,
    ];
  }

  bool _known(String m, AppLocalizations l10n) => {
    l10n.speseErrorAmount,
    l10n.speseErrorName,
    l10n.speseErrorPeople,
    l10n.speseErrorSplit,
  }.contains(m);

  /// Basis points as "12,5" (comma in Italian), no zeros after the comma.
  String _percentText(int bp) {
    final text = (bp / 100).toStringAsFixed(
      bp % 100 == 0 ? 0 : (bp % 10 == 0 ? 1 : 2),
    );
    return Localizations.localeOf(context).languageCode == 'it'
        ? text.replaceAll('.', ',')
        : text;
  }

  /// "%" split: what is left to reach 100 (basis points), or null.
  int? get _percentLeft {
    if (_mode != SpeseV2SplitMode.percent) return null;
    var sum = 0;
    for (final uid in _who) {
      sum += _typed(uid);
    }
    return 10000 - sum;
  }
}
