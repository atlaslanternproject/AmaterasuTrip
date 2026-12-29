// Pagina a elenco comune (quinto giro, blocco E): intestazione fissa, parte
// sopra facoltativa (schede), poi caricamento, errore, stato vuoto oppure
// l'elenco, con "+" fluttuante e tasto N. Con amaterasuKitPaginaEnabled
// l'errore usa il riquadro comune (con Riprova) e l'attesa quello paziente.
// Giro 11: "emptyLead" scorre insieme allo stato vuoto (mai fisso in alto);
// giro 14: sotto di lui lo stato vuoto sta al centro dello spazio rimasto.

import 'package:flutter/material.dart';
import 'amaterasu_auto_add.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_patient_loader.dart';
import 'package:amaterasutrip/core/widgets/feedback/amaterasu_error_box.dart';
import 'package:amaterasutrip/core/widgets/interaction/amaterasu_shortcuts.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_fixed_header_page.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class AmaterasuListPage<T> extends StatelessWidget {
  const AmaterasuListPage({
    super.key,
    required this.header,
    required this.items,
    required this.empty,
    required this.body,
    required this.errorText,
    this.top,
    this.emptyLead,
    this.bodyWhenEmpty = false,
    this.onAdd,
    this.floatingAdd,
    this.onRetry,
    this.maxWidth = AmaterasuLayout.listMaxWidth,
  });

  final Widget header;
  final AsyncValue<List<T>> items;

  /// Shown when the list is empty (usually with its own "Aggiungi").
  final Widget empty;
  final Widget Function(List<T> items) body;

  /// Why the list did not load and what to do, from lib/l10n.
  final String errorText;

  /// Shown under the header, above the content (e.g. tabs).
  final Widget? top;

  /// Giro 11 (A2): content shown above [empty] in the same scrolling area
  /// (e.g. the automatic notes), never in the fixed header.
  final Widget? emptyLead;

  /// Giro 11 (A3): the body decides about "empty" itself (Luoghi salvati
  /// collects the places of every section).
  final bool bodyWhenEmpty;

  /// The N key adds (null = no shortcut).
  final VoidCallback? onAdd;
  final Widget? floatingAdd;

  /// "Riprova" in the common error box (only with the switch on).
  final VoidCallback? onRetry;
  final double maxWidth;

  Widget _error(Object error) {
    if (!amaterasuKitPaginaEnabled) {
      return Center(
        child: Text(
          errorText,
          style: const TextStyle(color: AmaterasuColors.textSecondary),
        ),
      );
    }
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AmaterasuSpacing.lg),
        child: AmaterasuErrorBox(
          message: errorText,
          code: error is AmaterasuListError ? error.code : null,
          onRetry: onRetry,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final content = items.when(
      loading: () => amaterasuKitPaginaEnabled
          ? AmaterasuPatientLoader(
              slowText: AppLocalizations.of(context)!.listSlowLoading,
            )
          : const Center(child: AmaterasuLoader()),
      error: (error, _) => _error(error),
      data: (list) => list.isEmpty && !bodyWhenEmpty
          ? (emptyLead == null
                ? empty
                // Giro 14 (punto 17): Hikari in the middle of the space
                // left under the lead, as in every other empty page.
                : LayoutBuilder(
                    builder: (context, box) => SingleChildScrollView(
                      key: const Key('list-page-empty-lead'),
                      // Point 23: room under the content for the "+".
                      padding: EdgeInsets.only(
                        bottom: floatingAdd == null
                            ? 0
                            : AmaterasuSpacing.aboveBottomBar,
                      ),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: floatingAdd == null
                              ? box.maxHeight
                              : (box.maxHeight -
                                        AmaterasuSpacing.aboveBottomBar)
                                    .clamp(0, double.infinity),
                        ),
                        child: IntrinsicHeight(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              emptyLead!,
                              Expanded(child: Center(child: empty)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ))
          : body(list),
    );
    final page = amaterasuPageFrameEnabled
        // Header and content share the same width (step 5b).
        ? AmaterasuFixedHeaderPage(
            maxWidth: maxWidth,
            header: Column(children: [header, ?top]),
            body: content,
          )
        : Column(
            children: [
              header,
              ?top,
              Expanded(child: content),
            ],
          );
    return Scaffold(
      backgroundColor: AmaterasuColors.page,
      floatingActionButton: floatingAdd,
      body: SafeArea(
        child: AmaterasuAutoAdd(
          // Giro 20 (punti 14 e 16): ?add=1 opens "Nuovo" once loaded.
          onAdd: items.hasValue ? onAdd : null,
          child: onAdd == null
              ? page
              : AmaterasuShortcuts(onAdd: onAdd!, child: page),
        ),
      ),
    );
  }
}

/// An error with a technical code for the error box (e.g. permission-denied).
class AmaterasuListError {
  const AmaterasuListError(this.code);
  final String code;
}
