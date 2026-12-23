// Spese v2, passo 2a e 2c: "Nuova spesa" a 4 passi (Quanto e cosa; di
// gruppo o mia, chi ha pagato e stato; come si divide; controlla e salva
// con la ricevuta facoltativa) e "Spesa veloce" (importo, divisa in parti
// uguali tra tutti). Salva con BudgetApi.create, come il dialogo di oggi:
// i calcoli restano sul server, in unità minime intere.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_block_stack.dart';

import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_api.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_category_picker.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_money_input.dart';
import 'package:amaterasutrip/features/trips/data/services/drive_upload_folders.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/drive/trip_drive_upload_button.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_editor_steps.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'spese_v2_split.dart';

part 'spese_v2_expense_steps.dart';

class SpeseV2ExpenseForm extends StatefulWidget {
  const SpeseV2ExpenseForm({
    super.key,
    required this.api,
    required this.currency,
    this.quick = false,
    this.initialTitle,
    this.initialCategory,
    this.initialDate,
    this.initialMinorUnits,
    this.source,
    this.onCreated,
    this.onCreatedShared,
  });

  final BudgetApi api;
  final String currency;

  /// "Spesa veloce": amount only, split equally among everyone.
  final bool quick;
  final String? initialTitle;
  final String? initialCategory;
  final DateTime? initialDate;
  final int? initialMinorUnits;
  final (String, String)? source;
  final ValueChanged<String>? onCreated;
  final ValueChanged<bool>? onCreatedShared;

  @override
  State<SpeseV2ExpenseForm> createState() => _FormState();
}

class _FormState extends State<SpeseV2ExpenseForm> {
  late final _amount = TextEditingController(
    text: widget.initialMinorUnits == null
        ? ''
        : BudgetMoneyInput.plainText(
            widget.initialMinorUnits!,
            widget.currency,
          ),
  );
  late final _title = TextEditingController(text: widget.initialTitle ?? '');
  final _link = TextEditingController();
  final _values = <String, TextEditingController>{};
  late String _category = widget.initialCategory ?? 'other';
  bool _shared = true;
  String _status = 'paid';
  SpeseV2SplitMode _mode = SpeseV2SplitMode.equal;
  List<Map<String, String>> _people = const [];
  final _chosen = <String>{};
  List<String> _messages = const [];
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    widget.api.travelers().then((people) {
      if (!mounted) return;
      setState(() {
        _people = people;
        _chosen.addAll(people.map((p) => p['uid']!));
      });
    });
  }

  @override
  void dispose() {
    for (final c in [_amount, _title, _link, ..._values.values]) {
      c.dispose();
    }
    super.dispose();
  }

  void _set(VoidCallback change) => setState(change);

  TextEditingController _valueOf(String uid) =>
      _values.putIfAbsent(uid, TextEditingController.new);

  int? get _total {
    try {
      return BudgetMoneyInput.parse(_amount.text, widget.currency);
    } catch (_) {
      return null;
    }
  }

  /// Value typed for [uid] in the chosen mode (minor units, basis points
  /// or parts); 0 when empty or wrong.
  int _typed(String uid) {
    final text = _valueOf(uid).text.trim();
    if (text.isEmpty) return 0;
    try {
      return switch (_mode) {
        SpeseV2SplitMode.parts => int.parse(text),
        SpeseV2SplitMode.percent => BudgetMoneyInput.parse(text, 'EUR'),
        _ => BudgetMoneyInput.parse(text, widget.currency, allowZero: true),
      };
    } catch (_) {
      return 0;
    }
  }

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
    if (problems.isNotEmpty) return setState(() => _messages = problems);
    setState(() {
      _saving = true;
      _messages = const [];
    });
    try {
      final id = await widget.api.create(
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
      widget.onCreated?.call(id);
      widget.onCreatedShared?.call(_shared);
      if (mounted) Navigator.pop(context, true);
    } catch (_) {
      if (mounted) setState(() => _messages = [l10n.speseSaveError]);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return TripSectionEditorSteps(
      keyPrefix: 'spese-v2',
      title: widget.quick ? l10n.speseQuickTitle : l10n.speseNewTitle,
      steps: widget.quick
          ? [_quickStep(l10n)]
          : [
              _whatStep(l10n),
              _whoStep(l10n),
              if (_shared) _splitStep(l10n),
              _checkStep(l10n),
            ],
      messages: _messages,
      saving: _saving,
      onSave: _save,
    );
  }
}
