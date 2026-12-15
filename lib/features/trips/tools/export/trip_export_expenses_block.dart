// Blocco "Report spese" della pagina Esporta (Spese v2, passo 4c): con
// amaterasuSpeseV2Enabled il report delle spese sta solo qui, non più nella
// pagina Spese. Riusa lib/features/trips/budget/export: legge i dati solo
// al tocco, CSV per Excel o PDF da stampare. Solo lettura.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/files/amaterasu_files.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/features/trips/budget/export/budget_export_loader.dart';
import 'package:amaterasutrip/features/trips/budget/export/budget_export_model.dart';
import 'package:amaterasutrip/features/trips/budget/export/budget_export_writer.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_api.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/expenses/trip_expenses_export_button.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_block.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripExportExpensesBlock extends ConsumerStatefulWidget {
  const TripExportExpensesBlock({
    super.key,
    required this.tripId,
    this.load = loadBudgetExport,
    this.download = amaterasuDownloadText,
    this.print = amaterasuPrintHtml,
  });

  final String tripId;

  /// Replaced in tests.
  final Future<BudgetExport> Function(BudgetApi api) load;
  final bool Function(String name, String mime, String text) download;
  final bool Function(String html) print;

  @override
  ConsumerState<TripExportExpensesBlock> createState() => _BlockState();
}

class _BlockState extends ConsumerState<TripExportExpensesBlock> {
  bool _busy = false;

  Future<void> _export(bool pdf) async {
    final l10n = AppLocalizations.of(context)!;
    final it = Localizations.localeOf(context).languageCode == 'it';
    final messenger = ScaffoldMessenger.of(context);
    final api = ref.read(tripStaysBudgetApiProvider(widget.tripId));
    setState(() => _busy = true);
    try {
      final writer = BudgetExportWriter(
        await widget.load(api),
        TripExpensesExportButton.texts(l10n, it),
      );
      final ok = pdf
          ? widget.print(writer.html())
          : widget.download(
              'spese.csv',
              'text/csv;charset=utf-8',
              writer.csv(),
            );
      if (!ok) throw StateError('not available');
    } catch (_) {
      showAmaterasuMessageOn(messenger, l10n.budgetExportError);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return TripSectionBlock(
      key: const Key('export-expenses'),
      title: l10n.exportExpensesTitle,
      icon: Icons.receipt_long_rounded,
      children: [
        Text(
          l10n.exportExpensesBody,
          style: const TextStyle(color: AmaterasuColors.textSecondary),
        ),
        const SizedBox(height: AmaterasuSpacing.md),
        Wrap(
          spacing: AmaterasuSpacing.sm,
          runSpacing: AmaterasuSpacing.sm,
          children: [
            AmaterasuButton.secondary(
              key: const Key('export-expenses-csv'),
              label: l10n.budgetExportCsv,
              onPressed: _busy ? null : () => _export(false),
            ),
            AmaterasuButton.secondary(
              key: const Key('export-expenses-pdf'),
              label: l10n.budgetExportPdf,
              onPressed: _busy ? null : () => _export(true),
            ),
          ],
        ),
      ],
    );
  }
}
