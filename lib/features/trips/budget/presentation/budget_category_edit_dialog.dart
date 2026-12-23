// Dialogo per cambiare la categoria di una spesa.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

import 'budget_api.dart';
import 'budget_category_picker.dart';
import 'budget_dialog_chrome.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_dialog_frame.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';

class BudgetCategoryEditDialog extends StatefulWidget {
  const BudgetCategoryEditDialog({
    super.key,
    required this.api,
    required this.expenseId,
    required this.private,
    required this.initialCategory,
  });

  final BudgetApi api;
  final String expenseId;
  final bool private;
  final String initialCategory;

  @override
  State<BudgetCategoryEditDialog> createState() =>
      _BudgetCategoryEditDialogState();
}

class _BudgetCategoryEditDialogState extends State<BudgetCategoryEditDialog> {
  late String _selected = widget.initialCategory;
  bool _busy = false;
  String? _error;

  Future<void> _save() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.api.updateExpenseCategory(
        expenseId: widget.expenseId,
        private: widget.private,
        category: _selected,
      );
      if (mounted) {
        Navigator.pop(context, true);
      }
    } catch (error) {
      if (mounted) {
        setState(() => _error = error.toString());
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AmaterasuDialogFrame(
      mood: HikariMoods.form,
      backgroundColor: BudgetDialogChrome.background,
      shape: BudgetDialogChrome.shape,
      insetPadding: BudgetDialogChrome.insetPadding,
      titlePadding: BudgetDialogChrome.titlePadding,
      contentPadding: BudgetDialogChrome.contentPadding,
      actionsPadding: BudgetDialogChrome.actionsPadding,
      title: BudgetDialogChrome.header(
        title: l10n.b6EditCategory,
        icon: (amaterasuRoundedIconsEnabled
            ? Icons.category_rounded
            : Icons.category_outlined),
      ),
      content: SizedBox(
        width: 430,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BudgetCategoryPicker(
              api: widget.api,
              selected: _selected,
              enabled: !_busy,
              onChanged: (value) => setState(() => _selected = value),
            ),
            if (_error != null)
              Text(
                _error!,
                style: const TextStyle(color: AmaterasuColors.accentPeach),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.pop(context),
          child: Text(l10n.b6Cancel),
        ),
        FilledButton(onPressed: _busy ? null : _save, child: Text(l10n.b6Save)),
      ],
    );
  }
}
