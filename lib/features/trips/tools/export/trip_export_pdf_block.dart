// Blocco "PDF del viaggio" della pagina Esporta (tappa 3c): legge i dati
// solo premendo il pulsante e apre il riepilogo in una nuova scheda da
// stampare o salvare come PDF (lib/core/files); avviso se il browser blocca
// la scheda. Date e ore nel formato scelto in Aspetto. Con le Spese v2 una
// spunta aggiunge il report spese in coda (un solo PDF).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/files/amaterasu_files.dart';
import 'package:amaterasutrip/core/files/amaterasu_print_page.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_block.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/features/trips/budget/export/budget_export_loader.dart';
import 'package:amaterasutrip/features/trips/budget/export/budget_export_model.dart';
import 'package:amaterasutrip/features/trips/budget/export/budget_export_writer.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_api.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/expenses/trip_expenses_export_button.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'trip_export_data.dart';
import 'trip_pdf_parts.dart';
import 'trip_pdf_summary.dart';
import 'trip_pdf_cost_loader.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class TripExportPdfBlock extends ConsumerStatefulWidget {
  const TripExportPdfBlock({
    super.key,
    required this.tripId,
    this.print = amaterasuPrintHtml,
    this.expensesOption = amaterasuSpeseV2Enabled,
    this.loadExpenses = loadBudgetExport,
  });

  final String tripId;

  /// Opens the page to print; replaced in tests.
  final bool Function(String html) print;

  /// Shows the "add the expenses report" tick (Spese v2).
  final bool expensesOption;

  /// Reads the expenses report; replaced in tests.
  final Future<BudgetExport> Function(BudgetApi api) loadExpenses;

  @override
  ConsumerState<TripExportPdfBlock> createState() => _TripExportPdfBlockState();
}

class _TripExportPdfBlockState extends ConsumerState<TripExportPdfBlock> {
  bool _busy = false;
  bool _withExpenses = false;

  /// Blocco F: parti scelte e codici (spenti di serie).
  Set<TripPdfPart> _parts = {...tripPdfVisibleParts};
  bool _codes = false;

  Future<void> _open() async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final trip = ref.read(tripProvider(widget.tripId)).asData?.value;
    if (trip == null) return;
    setState(() => _busy = true);
    try {
      final data = await ref.read(tripExportLoaderProvider)(widget.tripId);
      var extra = '';
      if (widget.expensesOption && _withExpenses) {
        final api = ref.read(tripStaysBudgetApiProvider(widget.tripId));
        final export = await widget.loadExpenses(api);
        if (!mounted) return;
        final it = Localizations.localeOf(context).languageCode == 'it';
        extra = BudgetExportWriter(
          export,
          TripExpensesExportButton.texts(l10n, it),
        ).section(title: l10n.exportExpensesTitle);
      }
      // Blocco C (terzo giro): planned costs and linked expenses.
      final costs = amaterasuReportCostiEnabled
          ? await loadTripPdfCosts(
              api: ref.read(tripStaysBudgetApiProvider(widget.tripId)),
              data: data,
              tripCurrency: trip.currency,
            )
          : null;
      if (!mounted) return;
      final html = TripPdfSummary.html(
        costs: costs,
        trip: TripPdfTrip(
          name: trip.name,
          destination: trip.destination,
          start: trip.startDate,
          end: trip.endDate,
          folderUrl: trip.cloudArchive?.folderUrl,
        ),
        data: data,
        l10n: l10n,
        dayOf: (d) => AmaterasuDates.day(context, d),
        timeOf: (t) => AmaterasuDates.time(context, t),
        now: DateTime.now(),
        extra: extra,
        parts: amaterasuToolsV2Enabled ? _parts : null,
        codes: !amaterasuToolsV2Enabled || _codes,
        intro: !amaterasuToolsV2Enabled
            ? ''
            : tripPdfIntro(
                l10n,
                days: tripPdfDays(trip.startDate, trip.endDate),
                parts: _parts,
                expenses: extra.isNotEmpty,
                escape: amaterasuPrintEscape,
              ),
      );
      if (!widget.print(html)) {
        showAmaterasuMessageOn(messenger, l10n.exportPdfBlocked);
      }
    } catch (_) {
      showAmaterasuMessageOn(messenger, l10n.exportIcsFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final ready = ref.watch(tripProvider(widget.tripId)).asData?.value != null;
    return TripSectionBlock(
      title: l10n.exportPdf,
      icon: (amaterasuRoundedIconsEnabled
          ? Icons.picture_as_pdf_rounded
          : Icons.picture_as_pdf_outlined),
      children: [
        Text(
          l10n.exportPdfBody,
          style: const TextStyle(color: AmaterasuColors.textSecondary),
        ),
        if (amaterasuToolsV2Enabled)
          TripPdfChoices(
            parts: _parts,
            codes: _codes,
            withExpenses: widget.expensesOption ? _withExpenses : null,
            onChanged: (p, c, e) => setState(() {
              _parts = p;
              _codes = c;
              _withExpenses = e;
            }),
          )
        else if (widget.expensesOption)
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.exportPdfWithExpenses,
                  style: const TextStyle(color: AmaterasuColors.textPrimary),
                ),
              ),
              Switch(
                key: const Key('export-pdf-expenses'),
                value: _withExpenses,
                onChanged: (v) => setState(() => _withExpenses = v),
              ),
            ],
          ),
        const SizedBox(height: AmaterasuSpacing.md),
        AmaterasuButton.large(
          key: const Key('export-pdf-open'),
          label: l10n.exportPdfButton,
          leading: const Icon(
            (amaterasuRoundedIconsEnabled
                ? Icons.print_rounded
                : Icons.print_outlined),
          ),
          loading: _busy,
          onPressed: !ready || _busy ? null : _open,
        ),
      ],
    );
  }
}
