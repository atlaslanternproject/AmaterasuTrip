// Separatore con testo centrale (es. "oppure") usato nelle schermate di accesso.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../../theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class AmaterasuDivider extends StatelessWidget {
  final String? text;
  const AmaterasuDivider({super.key, this.text});
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Row(
      children: [
        const Expanded(child: Divider(color: AmaterasuColors.border)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AmaterasuSpacing.sm2),
          child: Text(
            text ?? l10n.commonOr,
            style: const TextStyle(color: AmaterasuColors.white54),
          ),
        ),
        const Expanded(child: Divider(color: AmaterasuColors.border)),
      ],
    );
  }
}
