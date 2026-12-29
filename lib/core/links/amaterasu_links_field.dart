// Campo "Link utili" comune, con lo stesso aspetto e comportamento di
// quello della bucket list: una riga per link (con "Rimuovi link"), sempre
// almeno una riga vuota, pulsante "Aggiungi un link" fino al massimo.
// Lo stato (AmaterasuLinksDraft) dà i link puliti e quelli non validi.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'amaterasu_web_link.dart';

class AmaterasuLinksDraft {
  AmaterasuLinksDraft(List<String> initial, {this.max = 10})
    : rows = [
        for (final link in initial) TextEditingController(text: link),
        if (initial.isEmpty) TextEditingController(),
      ];

  final int max;
  final List<TextEditingController> rows;

  /// Filled links, trimmed, in order.
  List<String> get links => [
    for (final row in rows)
      if (row.text.trim().isNotEmpty) AmaterasuWebLink.tidy(row.text),
  ];

  bool get valid =>
      links.length <= max && links.every(AmaterasuWebLink.isValid);

  void add() => rows.add(TextEditingController());

  /// Puts [link] in the first empty row, or in a new one (blocco H: the
  /// link of a file just uploaded to Drive). False when full.
  bool put(String link) {
    for (final row in rows) {
      if (row.text.trim().isEmpty) {
        row.text = link;
        return true;
      }
    }
    if (rows.length >= max) return false;
    rows.add(TextEditingController(text: link));
    return true;
  }

  void removeAt(int index) {
    final removed = rows.removeAt(index);
    // Disposed after the frame that still shows it.
    WidgetsBinding.instance.addPostFrameCallback((_) => removed.dispose());
    if (rows.isEmpty) rows.add(TextEditingController());
  }

  void dispose() {
    for (final row in rows) {
      row.dispose();
    }
  }
}

/// The error under a link field: null when empty or a good link.
String? amaterasuLinkError(String text, AppLocalizations l10n) =>
    text.trim().isEmpty || AmaterasuWebLink.isValid(AmaterasuWebLink.tidy(text))
    ? null
    : l10n.commonLinkInvalid;

class AmaterasuLinksField extends StatelessWidget {
  /// Giro 20 (punto 55): a Drive folder put by "Usa la cartella del
  /// Drive" shows its readable name, not the address.
  Widget? _folder(String text, int i, AppLocalizations l10n) {
    final name = amaterasuUsaCartellaEnabled
        ? AmaterasuWebLink.driveFolderName(text)
        : null;
    if (name == null) return null;
    return InputDecorator(
      key: Key('$keyPrefix-link-folder-$i'),
      decoration: InputDecoration(
        labelText: l10n.commonLinkNumber(i + 1),
        prefixIcon: const Icon(Icons.folder_shared_rounded),
      ),
      child: Text(
        name.isEmpty
            ? l10n.driveFolderLinkPlain
            : l10n.driveFolderLinkName(name),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  const AmaterasuLinksField({
    super.key,
    required this.keyPrefix,
    required this.draft,
    required this.onChanged,
  });

  final String keyPrefix;
  final AmaterasuLinksDraft draft;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < draft.rows.length; i++) ...[
          Row(
            key: ObjectKey(draft.rows[i]),
            children: [
              Expanded(
                child:
                    _folder(draft.rows[i].text, i, l10n) ??
                    TextField(
                      key: Key('$keyPrefix-link-$i'),
                      controller: draft.rows[i],
                      keyboardType: TextInputType.url,
                      onChanged: (_) => onChanged(),
                      decoration: InputDecoration(
                        labelText: l10n.commonLinkNumber(i + 1),
                        // Giro 20 (punto 54): the error under the field.
                        errorText: amaterasuLinkError(draft.rows[i].text, l10n),
                        prefixIcon: const Icon(
                          (amaterasuRoundedIconsEnabled
                              ? Icons.link_rounded
                              : Icons.link_outlined),
                        ),
                      ),
                    ),
              ),
              IconButton(
                key: Key('$keyPrefix-link-remove-$i'),
                tooltip: l10n.commonLinkRemove,
                onPressed: () {
                  draft.removeAt(i);
                  onChanged();
                },
                icon: const Icon(
                  (amaterasuRoundedIconsEnabled
                      ? Icons.remove_circle_rounded
                      : Icons.remove_circle_outline),
                  color: AmaterasuColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AmaterasuSpacing.sm),
        ],
        AmaterasuButton.secondary(
          key: Key('$keyPrefix-link-add'),
          onPressed: draft.rows.length >= draft.max
              ? null
              : () {
                  draft.add();
                  onChanged();
                },
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.add_link_rounded
              : Icons.add_link),
          label: l10n.commonLinkAdd,
        ),
      ],
    );
  }
}
