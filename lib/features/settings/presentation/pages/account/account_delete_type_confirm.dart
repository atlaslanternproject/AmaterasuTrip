// "Scrivi ELIMINA per confermare" (giro 2, blocco D, tavola AccountElimina):
// al posto della casella, la conferma vale solo quando la parola scritta è
// quella giusta (maiuscole o minuscole non contano).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class AccountDeleteTypeConfirm extends StatelessWidget {
  const AccountDeleteTypeConfirm({
    super.key,
    required this.enabled,
    required this.onChanged,
  });

  final bool enabled;

  /// Called with true when the typed word is the right one.
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final word = l10n.accountDeleteTypeWord;
    return TextField(
      key: const Key('account-delete-type'),
      enabled: enabled,
      autocorrect: false,
      textAlign: TextAlign.center,
      style: const TextStyle(
        color: AmaterasuColors.textPrimary,
        fontSize: AmaterasuTextSize.body,
        letterSpacing: 2,
      ),
      decoration: InputDecoration(
        labelText: l10n.accountDeleteTypeLabel(word),
        hintText: word,
      ),
      onChanged: (text) =>
          onChanged(text.trim().toUpperCase() == word.toUpperCase()),
    );
  }
}
