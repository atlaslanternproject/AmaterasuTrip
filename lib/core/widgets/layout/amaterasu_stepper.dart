// AmaterasuStepper: il componente comune per creare qualcosa a passi
// (nuovo viaggio, "Nuovo" delle sezioni). Barra di avanzamento "Passo N di
// M · nome", un blocco per passo, Indietro / Avanti / Salva; sul computer
// Invio va avanti (non mentre si scrive) ed Esc annulla.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/services.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:amaterasutrip/core/widgets/interaction/amaterasu_shortcuts.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_unsaved_guard.dart';
import 'amaterasu_stepper_progress.dart';

class AmaterasuStepper extends StatefulWidget {
  const AmaterasuStepper({
    super.key,
    required this.keyPrefix,
    required this.title,
    required this.steps,
    required this.messages,
    required this.saving,
    required this.onSave,
    this.stepLabels,
    this.saveLabel,
    this.canAdvance,
    this.onCancel,
    this.titleStyle,
    this.missingOf,
  });

  final String keyPrefix;
  final String title;
  final List<Widget> steps;
  final List<String> messages;
  final bool saving;
  final VoidCallback onSave;

  /// Nome di ogni passo, mostrato dopo "Passo N di M · ".
  final List<String>? stepLabels;

  /// Testo dell'ultimo pulsante (di serie "Salva").
  final String? saveLabel;

  /// Se il passo [step] è completo; di serie sempre vero.
  final bool Function(int step)? canAdvance;

  /// Annulla al primo passo ed Esc; di serie chiude con false.
  final VoidCallback? onCancel;
  final TextStyle? titleStyle;

  /// What is still missing on [step] (shown under a grey "Avanti").
  final String? Function(int step)? missingOf;

  @override
  State<AmaterasuStepper> createState() => _AmaterasuStepperState();
}

class _AmaterasuStepperState extends State<AmaterasuStepper> {
  int _step = 0;

  bool get _last => _step == widget.steps.length - 1;
  bool get _ready => widget.canAdvance?.call(_step) ?? true;

  void _next() {
    if (!_ready) return;
    _last ? widget.onSave() : setState(() => _step++);
  }

  void _cancel() => widget.onCancel != null
      ? widget.onCancel!()
      : AmaterasuUnsavedGuard.close(context);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final total = widget.steps.length;
    final saving = widget.saving;
    final labels = widget.stepLabels;
    final stepText = labels == null || labels[_step].isEmpty
        ? l10n.sectionsStepOf(_step + 1, total)
        : '${l10n.sectionsStepOf(_step + 1, total)} · ${labels[_step]}';
    final missing = _ready ? null : widget.missingOf?.call(_step);
    AmaterasuUnsavedGuard.saveWith(context, widget.onSave);
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.enter): () {
          if (!AmaterasuShortcuts.typing && !saving) _next();
        },
        const SingleActivator(LogicalKeyboardKey.escape): _cancel,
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
                  style:
                      widget.titleStyle ??
                      const TextStyle(
                        color: AmaterasuColors.textPrimary,
                        fontSize: AmaterasuTextSize.title,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
              // Ottavo giro, blocco K: con un solo passo la barra non serve.
              if (!amaterasuPiccoli2Enabled || total > 1)
                AmaterasuStepperProgress(
                  keyPrefix: widget.keyPrefix,
                  text: stepText,
                  value: (_step + 1) / total,
                ),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AmaterasuSpacing.md),
                  // Giro 20: one scope per step for the unsaved guard.
                  child: KeyedSubtree(
                    key: ValueKey('step-$_step'),
                    child: widget.steps[_step],
                  ),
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
                // Giro 11 (M): with large text on a phone the two buttons go
                // one under the other instead of leaving the edge.
                child: OverflowBar(
                  alignment: MainAxisAlignment.spaceBetween,
                  overflowAlignment: OverflowBarAlignment.end,
                  overflowSpacing: AmaterasuSpacing.sm,
                  children: [
                    AmaterasuButton.tertiary(
                      key: Key('${widget.keyPrefix}-step-back'),
                      label: _step == 0
                          ? l10n.sectionsCancel
                          : l10n.sectionsStepBack,
                      onPressed: saving
                          ? null
                          : () => _step == 0
                                ? _cancel()
                                : setState(() => _step--),
                    ),
                    AmaterasuButton.primary(
                      key: Key(
                        _last
                            ? '${widget.keyPrefix}-save'
                            : '${widget.keyPrefix}-step-next',
                      ),
                      label: _last
                          ? (widget.saveLabel ?? l10n.sectionsSave)
                          : l10n.sectionsStepNext,
                      onPressed: saving || !_ready ? null : _next,
                    ),
                  ],
                ),
              ),
              if (missing != null)
                AmaterasuStepperMissing(
                  keyPrefix: widget.keyPrefix,
                  text: missing,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
