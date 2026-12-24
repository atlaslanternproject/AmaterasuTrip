// Giro 12, blocco A (2.1.0): "Ricevuta" di una spesa condivisa, come in
// Nuova spesa (Aggiungi un file, incolla un link) più Apri e Togli. Passa
// dal server (setBudgetExpenseReceipt): non cambia gli importi, nessuna
// approvazione. Togli non cancella il file da Drive e il popup lo dice.

import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/links/amaterasu_link_chip.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_group_label.dart';
import 'package:amaterasutrip/features/trips/data/services/drive_upload_folders.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/drive/trip_drive_upload_button.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// Saves the receipt link (null removes it).
typedef BudgetReceiptSave = Future<void> Function(String? link);

class BudgetExpenseReceipt extends StatefulWidget {
  const BudgetExpenseReceipt({
    super.key,
    required this.tripId,
    required this.expenseId,
    required this.expense,
    this.save,
  });

  final String tripId;
  final String expenseId;
  final Map<String, dynamic> expense;

  /// Replaces the server call in tests.
  final BudgetReceiptSave? save;

  @override
  State<BudgetExpenseReceipt> createState() => _BudgetExpenseReceiptState();
}

class _BudgetExpenseReceiptState extends State<BudgetExpenseReceipt> {
  final _field = TextEditingController();
  late String? _link = _valid(widget.expense['link']);
  bool _busy = false;

  static String? _valid(Object? raw) {
    if (raw is! String) return null;
    final link = raw.trim();
    final uri = Uri.tryParse(link);
    return uri != null && uri.scheme == 'https' && uri.host.isNotEmpty
        ? link
        : null;
  }

  @override
  void dispose() {
    _field.dispose();
    super.dispose();
  }

  Future<void> _server(String? link) =>
      FirebaseFunctions.instanceFor(
        region: 'europe-west1',
      ).httpsCallable('setBudgetExpenseReceipt').call<Object?>({
        'tripId': widget.tripId,
        'expenseId': widget.expenseId,
        'link': link,
      });

  Future<bool> _send(String? link, String done) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      await (widget.save ?? _server)(link);
      if (!mounted) return false;
      setState(() {
        _busy = false;
        _link = link;
      });
      showAmaterasuMessage(context, done);
      return true;
    } catch (_) {
      if (!mounted) return false;
      setState(() => _busy = false);
      showAmaterasuMessage(context, l10n.budgetReceiptFailed);
      return false;
    }
  }

  Future<void> _saveLink(String raw) async {
    final l10n = AppLocalizations.of(context)!;
    final link = _valid(raw);
    if (link == null) {
      showAmaterasuMessage(context, l10n.budgetReceiptInvalid);
      return;
    }
    if (await _send(link, l10n.budgetReceiptSaved)) _field.clear();
  }

  Future<void> _remove() async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await confirmAmaterasuAction(
      context,
      title: l10n.budgetReceiptRemoveTitle,
      body: l10n.budgetReceiptRemoveBody,
      confirmLabel: l10n.budgetReceiptRemove,
      // Not destructive: the file stays on Drive, the link can come back.
      icon: Icons.receipt_long_rounded,
      keyPrefix: 'budget-receipt-remove',
    );
    if (ok && mounted) await _send(null, l10n.budgetReceiptRemoved);
  }

  DateTime _date() =>
      DateTime.tryParse('${widget.expense['expenseDate'] ?? ''}') ??
      DateTime.now();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final link = _link;
    return Column(
      key: const Key('budget-receipt'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AmaterasuGroupLabel(l10n.budgetReceiptTitle),
        Text(
          l10n.budgetReceiptNote,
          style: const TextStyle(color: AmaterasuColors.textSecondary),
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        if (link != null)
          Wrap(
            spacing: AmaterasuSpacing.sm,
            runSpacing: AmaterasuSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              AmaterasuLinkChip(
                key: const Key('budget-receipt-open'),
                link: link,
                label: l10n.budgetReceiptOpen,
              ),
              AmaterasuButton.secondary(
                key: const Key('budget-receipt-remove'),
                icon: Icons.link_off_rounded,
                label: l10n.budgetReceiptRemove,
                onPressed: _busy ? null : _remove,
              ),
            ],
          )
        else ...[
          TextField(
            key: const Key('budget-receipt-field'),
            controller: _field,
            keyboardType: TextInputType.url,
            decoration: InputDecoration(
              labelText: l10n.speseReceiptLink,
              helperText: l10n.speseReceiptHelp,
              helperMaxLines: 3,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.sm),
          AmaterasuButton.secondary(
            key: const Key('budget-receipt-save'),
            icon: Icons.link_rounded,
            label: l10n.budgetReceiptSaveLink,
            onPressed: _busy ? null : () => _saveLink(_field.text),
          ),
          TripDriveUploadButton(
            tripId: widget.tripId,
            keyPrefix: 'budget-receipt',
            path: () => driveExpensesPath,
            date: _date,
            title: () => '${widget.expense['title'] ?? ''}',
            onUploaded: _saveLink,
          ),
        ],
      ],
    );
  }
}
