// "Nuovo" a passi (passi 6l e 6x, amaterasuStepperEditorsEnabled): creare
// un elemento è una card con un blocco dell'editor per passo, barra di
// avanzamento, Indietro / Avanti / Salva; i dettagli sono l'ultimo passo,
// facoltativo. Sul computer Invio va avanti (non mentre si scrive) ed Esc
// chiude. Modificare un elemento resta l'editor a tendina.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:amaterasutrip/core/widgets/interaction/amaterasu_shortcuts.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripSectionEditorSteps extends StatefulWidget {
  const TripSectionEditorSteps({
    super.key,
    required this.keyPrefix,
    required this.title,
    required this.steps,
    required this.messages,
    required this.saving,
    required this.onSave,
  });

  final String keyPrefix;
  final String title;
  final List<Widget> steps;
  final List<String> messages;
  final bool saving;
  final VoidCallback onSave;

  @override
  State<TripSectionEditorSteps> createState() => _StepsState();
}

class _StepsState extends State<TripSectionEditorSteps> {
  int _step = 0;

  bool get _last => _step == widget.steps.length - 1;

  void _next() => _last ? widget.onSave() : setState(() => _step++);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final total = widget.steps.length;
    final saving = widget.saving;
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.enter): () {
          if (!AmaterasuShortcuts.typing && !saving) _next();
        },
        const SingleActivator(LogicalKeyboardKey.escape): () =>
            Navigator.pop(context, false),
      },
      child: Focus(
        autofocus: true,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AmaterasuLayout.narrowMaxWidth,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AmaterasuSpacing.lg,
                  AmaterasuSpacing.lg,
                  AmaterasuSpacing.lg,
                  AmaterasuSpacing.xs,
                ),
                child: Text(
                  widget.title,
                  style: const TextStyle(
                    color: AmaterasuColors.textPrimary,
                    fontSize: AmaterasuTextSize.title,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AmaterasuSpacing.lg,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.sectionsStepOf(_step + 1, total),
                      key: Key('${widget.keyPrefix}-step'),
                      style: const TextStyle(
                        color: AmaterasuColors.textSecondary,
                        fontSize: AmaterasuTextSize.label,
                      ),
                    ),
                    const SizedBox(height: AmaterasuSpacing.xs),
                    LinearProgressIndicator(
                      value: (_step + 1) / total,
                      color: AmaterasuColors.accentBudget,
                      backgroundColor: AmaterasuColors.surfaceWarm,
                    ),
                  ],
                ),
              ),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AmaterasuSpacing.md),
                  child: widget.steps[_step],
                ),
              ),
              for (final message in widget.messages)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AmaterasuSpacing.lg,
                  ),
                  child: Text(
                    message,
                    key: Key('${widget.keyPrefix}-editor-error'),
                    style: const TextStyle(
                      color: AmaterasuColors.accentErrorSoft,
                      fontSize: AmaterasuTextSize.bodySmall,
                    ),
                  ),
                ),
              if (saving) const AmaterasuLoader(),
              Padding(
                padding: const EdgeInsets.all(AmaterasuSpacing.sm2),
                child: Row(
                  children: [
                    AmaterasuButton.tertiary(
                      key: Key('${widget.keyPrefix}-step-back'),
                      label: _step == 0
                          ? l10n.sectionsCancel
                          : l10n.sectionsStepBack,
                      onPressed: saving
                          ? null
                          : () => _step == 0
                                ? Navigator.pop(context, false)
                                : setState(() => _step--),
                    ),
                    const Spacer(),
                    AmaterasuButton.primary(
                      key: Key(
                        _last
                            ? '${widget.keyPrefix}-save'
                            : '${widget.keyPrefix}-step-next',
                      ),
                      label: _last ? l10n.sectionsSave : l10n.sectionsStepNext,
                      onPressed: saving ? null : _next,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The steps of a new item: each essential block, then the details.
List<Widget> tripSectionStepsOf(
  List<Widget> children,
  bool Function(Widget) isDetail,
) {
  final details = children.where(isDetail).toList();
  return [
    for (final c in children)
      if (!isDetail(c)) c,
    if (details.isNotEmpty) Column(children: details),
  ];
}

/// Step 6e: labels always above the fields of [child].
Widget tripSectionLabelsAbove(BuildContext context, Widget child) {
  final theme = Theme.of(context);
  return Theme(
    data: theme.copyWith(
      inputDecorationTheme: theme.inputDecorationTheme.copyWith(
        floatingLabelBehavior: FloatingLabelBehavior.always,
        alignLabelWithHint: true,
      ),
    ),
    child: child,
  );
}
