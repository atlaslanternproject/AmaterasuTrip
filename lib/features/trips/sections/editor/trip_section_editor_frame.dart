// Cornice comune degli editor delle sezioni: dialogo largo al massimo 640
// punti (margini ridotti su telefono), titolo, blocchi scorrevoli, messaggi
// dei problemi trovati e pulsanti Annulla / Salva. Con
// amaterasuSidePanelEditorsEnabled: a tutto schermo sul telefono e pannello
// a destra sul computer (passo 5e).
// Giro 11: sempre il popup al centro (amaterasuEditorCentraleEnabled).

import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_editor_panel.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_new_dialog.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_unsaved_guard.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/inputs/amaterasu_fold_section.dart';
import 'trip_section_block.dart';
import 'trip_section_editor_steps.dart';
import 'trip_section_wide_save.dart';

export 'trip_section_editor_save.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';

/// Opens [editor] in a dialog; true when it was saved (it pops with true).
Future<bool> showTripSectionEditor(BuildContext context, Widget editor) async {
  // Giro 11 (C1): always the centred popup, never full screen or a side
  // panel; on the phone with room around it.
  if (!amaterasuEditorCentraleEnabled &&
      amaterasuSidePanelEditorsEnabled &&
      amaterasuEditorPanelFits(context)) {
    return await showAmaterasuEditorPanel<bool>(context, editor) ?? false;
  }
  final narrow = MediaQuery.sizeOf(context).width < AmaterasuLayout.tabletFrom;
  final saved = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    // Giro 16 (punto 6): the one frame of every "Nuovo".
    builder: (_) => amaterasuEditorCentraleEnabled
        ? AmaterasuNewDialog(child: editor)
        : AmaterasuUnsavedGuard(
            outside: true,
            child: Dialog(
              backgroundColor: AmaterasuColors.surfaceCard,
              insetPadding: EdgeInsets.all(
                narrow
                    ? (amaterasuEditorCentraleEnabled
                          ? AmaterasuSpacing.md
                          : AmaterasuSpacing.sm)
                    : AmaterasuSpacing.lg,
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AmaterasuLayout.formMaxWidth,
                ),
                child: editor,
              ),
            ),
          ),
  );
  return saved ?? false;
}

class TripSectionEditorFrame extends StatelessWidget {
  const TripSectionEditorFrame({
    super.key,
    required this.keyPrefix,
    required this.title,
    required this.children,
    required this.messages,
    required this.saving,
    required this.onSave,
    this.savingLabel,
    this.isNew = false,
  });

  /// A new item: essential blocks open, the others under "Aggiungi
  /// dettagli" (one closed fold); when editing, every block as before.
  final bool isNew;

  final String keyPrefix;
  final String title;
  final List<Widget> children;
  final List<String> messages;
  final bool saving;
  final VoidCallback onSave;

  /// Giro 19: Save says "Caricamento nel Drive…" while files upload.
  final String? savingLabel;

  static bool _isDetail(Widget w) =>
      w is TripSectionDetailBlock || (w is TripSectionBlock && w.detail);

  List<Widget> _blocks(BuildContext context) {
    final details = children.where(_isDetail).toList();
    if (!isNew || details.isEmpty) return children;
    return [
      for (final c in children)
        if (!_isDetail(c)) c,
      AmaterasuFoldSection(
        key: Key('$keyPrefix-details'),
        title: AppLocalizations.of(context)!.sectionsAddDetails,
        icon: Icons.add_circle_outline_rounded,
        initiallyOpen: false,
        // A problem in a detail: open so that it can be seen.
        forceOpen: messages.isNotEmpty,
        children: details,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    AmaterasuUnsavedGuard.saveWith(context, onSave);
    // Step 6l: a new item is created step by step (one block per step).
    final steps = amaterasuStepperEditorsEnabled && isNew
        ? tripSectionStepsOf(children, _isDetail)
        : const <Widget>[];
    if (steps.length > 1) {
      return TripSectionEditorSteps(
        keyPrefix: keyPrefix,
        title: title,
        steps: steps,
        messages: messages,
        saving: saving,
        onSave: onSave,
        savingLabel: savingLabel,
      );
    }
    final column = amaterasuSectionsV2Enabled && !isNew
        ? TripSectionFoldedBlocks(child: _column(context, l10n))
        : _column(context, l10n);
    if (amaterasuEditorLayoutEnabled) {
      return tripSectionLabelsAbove(context, column);
    }
    return column;
  }

  Widget _column(BuildContext context, AppLocalizations l10n) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AmaterasuSpacing.legacy20,
            AmaterasuSpacing.legacy18,
            AmaterasuSpacing.legacy20,
            AmaterasuSpacing.sm,
          ),
          child: Text(
            title,
            style: const TextStyle(
              color: AmaterasuColors.textPrimary,
              fontSize: AmaterasuTextSize.title,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Flexible(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AmaterasuSpacing.md,
            ),
            child: Column(children: _blocks(context)),
          ),
        ),
        for (final message in messages)
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AmaterasuSpacing.legacy20,
              AmaterasuSpacing.xs,
              AmaterasuSpacing.legacy20,
              0,
            ),
            child: Text(
              message,
              key: Key('$keyPrefix-editor-error'),
              style: const TextStyle(
                color: AmaterasuColors.accentErrorSoft,
                fontSize: AmaterasuTextSize.bodySmall,
              ),
            ),
          ),
        if (saving) const AmaterasuLoader(),
        if (amaterasuEditorLayoutEnabled)
          TripSectionWideSave(
            keyPrefix: keyPrefix,
            saving: saving,
            onSave: onSave,
            savingLabel: savingLabel,
          )
        else
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AmaterasuSpacing.sm2,
              AmaterasuSpacing.sm,
              AmaterasuSpacing.sm2,
              AmaterasuSpacing.sm2,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                AmaterasuButton.tertiary(
                  label: l10n.sectionsCancel,
                  onPressed: saving
                      ? null
                      : () => AmaterasuUnsavedGuard.close(context),
                ),
                const SizedBox(width: AmaterasuSpacing.sm),
                AmaterasuButton.primary(
                  key: Key('$keyPrefix-save'),
                  label: l10n.sectionsSave,
                  onPressed: saving ? null : onSave,
                ),
              ],
            ),
          ),
      ],
    );
  }
}
