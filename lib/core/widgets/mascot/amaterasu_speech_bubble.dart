// Fumetto di Hikari: nome, testo (sempre dai file di traduzione, mai
// generato) e pulsanti. I testi lunghi si leggono a battute ("Avanti"),
// divise tra una frase e l'altra; i pulsanti compaiono all'ultima battuta.

import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../theme/amaterasu_colors.dart';
import '../../theme/amaterasu_radius.dart';
import '../../theme/amaterasu_spacing.dart';
import 'hikari_lines.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';

class AmaterasuSpeechBubble extends StatefulWidget {
  const AmaterasuSpeechBubble({
    super.key,
    required this.text,
    this.actions = const [],
  });

  final String text;
  final List<Widget> actions;

  @override
  State<AmaterasuSpeechBubble> createState() => _AmaterasuSpeechBubbleState();
}

class _AmaterasuSpeechBubbleState extends State<AmaterasuSpeechBubble> {
  late List<String> _lines = splitHikariLines(widget.text);
  int _index = 0;

  @override
  void didUpdateWidget(AmaterasuSpeechBubble old) {
    super.didUpdateWidget(old);
    if (old.text != widget.text) {
      _lines = splitHikariLines(widget.text);
      _index = 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final last = _index >= _lines.length - 1;
    return Container(
      padding: const EdgeInsets.all(AmaterasuSpacing.md),
      decoration: BoxDecoration(
        color: AmaterasuColors.surfaceRaised,
        borderRadius: BorderRadius.circular(AmaterasuRadius.md),
        border: Border.all(color: AmaterasuColors.primary, width: 1.5),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.mascotLabel,
            style: const TextStyle(
              color: AmaterasuColors.primary,
              fontSize: AmaterasuTextSize.body,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.xs),
          Text(
            _lines.isEmpty ? '' : _lines[_index],
            key: const Key('hikari-line'),
            style: const TextStyle(
              color: AmaterasuColors.textPrimary,
              fontSize: AmaterasuTextSize.body,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.sm),
          Wrap(
            alignment: WrapAlignment.end,
            spacing: AmaterasuSpacing.sm,
            children: last
                ? widget.actions
                : [
                    TextButton(
                      key: const Key('hikari-next'),
                      onPressed: () => setState(() => _index++),
                      child: Text(l10n.mascotNext),
                    ),
                  ],
          ),
        ],
      ),
    );
  }
}
