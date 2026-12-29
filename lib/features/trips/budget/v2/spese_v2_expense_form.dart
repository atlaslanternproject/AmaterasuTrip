// Spese v2, passo 2a e 2c: "Nuova spesa" a 4 passi (Quanto e cosa; di
// gruppo o mia, chi ha pagato e stato; come si divide; controlla e salva
// con la ricevuta facoltativa) e "Spesa veloce" (importo, divisa in parti
// uguali tra tutti). Salva con BudgetApi.create, come il dialogo di oggi:
// i calcoli restano sul server, in unità minime intere.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_block_stack.dart';

import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_api.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_category_picker.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_money_input.dart';
import 'package:amaterasutrip/features/trips/data/services/drive_upload_folders.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/drive/trip_drive_pending.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/drive/trip_drive_save_flow.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/drive/trip_drive_upload_button.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_editor_steps.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_pickers.dart';
import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'spese_v2_split.dart';
import 'spese_v2_summary_line.dart';

part 'spese_v2_expense_steps.dart';
part 'spese_v2_expense_checks.dart';
part 'spese_v2_expense_split_step.dart';
part 'spese_v2_expense_values.dart';
part 'spese_v2_expense_save.dart';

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

  /// Giro 20: the day of the expense, today unless chosen (step 1).
  late DateTime _date = DateUtils.dateOnly(
    widget.initialDate ?? DateTime.now(),
  );
  bool _shared = true;
  String _status = 'paid';
  SpeseV2SplitMode _mode = SpeseV2SplitMode.equal;
  List<Map<String, String>> _people = const [];
  final _chosen = <String>{};
  List<String> _messages = const [];
  bool _saving = false;

  /// Giro 19: the receipt file waits for Save (one file, as the link).
  final _receipt = TripDrivePending(max: 1);

  /// Giro 19: Save says "Caricamento nel Drive…" while it uploads.
  String? _savingLabel;

  @override
  void initState() {
    super.initState();
    // Giro 14: i passi (parte, riepilogo) seguono quello che si scrive.
    for (final c in [_amount, _title]) {
      c.addListener(() => mounted ? setState(() {}) : null);
    }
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
    _receipt.dispose();
    super.dispose();
  }

  void _set(VoidCallback change) => setState(change);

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
      stepLabels: widget.quick
          ? null
          : [
              l10n.speseStepWhat,
              l10n.speseStepWho,
              if (_shared) l10n.speseStepSplit,
              l10n.speseCheck,
            ],
      messages: _stillTrue(l10n),
      missingOf: amaterasuModuliChiariEnabled
          ? (step) => _missingAt(step, l10n)
          : null,
      saving: _saving,
      savingLabel: _savingLabel,
      onSave: _save,
    );
  }
}
