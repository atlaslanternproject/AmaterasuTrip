// Pannello "Incolla una conferma" (blocco D, tavola IncollaConferma): campo
// per il testo della mail, riga "Trovato: 2 voli, codice XK7P2Q, 12 apr. Va
// in Trasporti." aggiornata mentre si scrive, e "Controlla e salva" che
// restituisce quello che si è capito (si apre poi l'editor già compilato).

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/files/amaterasu_files.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_confirmation_parser.dart';
import 'trip_paste_confirmation_help.dart';

/// Apre il pannello; null se si chiude senza "Controlla e salva".
Future<TripConfirmation?> showTripPasteConfirmation(
  BuildContext context, {
  DateTime? today,
}) => showAmaterasuSheet<TripConfirmation>(
  context,
  mood: amaterasuPasteV2Enabled ? HikariMoods.guide : HikariMood.neutra,
  line: amaterasuPasteV2Enabled
      ? AppLocalizations.of(context)!.pasteHikari
      : null,
  builder: (_) => _PasteBody(today: today ?? DateTime.now()),
);

class _PasteBody extends StatefulWidget {
  const _PasteBody({required this.today});

  final DateTime today;

  @override
  State<_PasteBody> createState() => _PasteBodyState();
}

class _PasteBodyState extends State<_PasteBody> {
  final _text = TextEditingController();
  var _found = const TripConfirmation();
  String? _note;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _read(String value) => setState(() {
    _note = null;
    _found = parseTripConfirmation(value, widget.today);
  });

  void _put(String? text, String failed) {
    if (!mounted) return;
    if (text == null) return;
    if (text.trim().isEmpty) {
      setState(() => _note = failed);
      return;
    }
    _text.text = text;
    _read(text);
  }

  Future<void> _fromClipboard(AppLocalizations l10n) async {
    String? text;
    try {
      text = (await Clipboard.getData(Clipboard.kTextPlain))?.text ?? '';
    } catch (_) {
      text = '';
    }
    _put(text, l10n.pasteClipboardEmpty);
  }

  Future<void> _fromPdf(AppLocalizations l10n) async =>
      _put(await amaterasuPickPdfText(), l10n.pastePdfNothing);

  String _summary(AppLocalizations l10n) {
    final f = _found;
    final date = f.date == null
        ? null
        : MaterialLocalizations.of(context).formatShortMonthDay(f.date!);
    final parts = [
      if (f.legs.isNotEmpty) l10n.pasteFlights(f.legs.length),
      if (f.code != null) l10n.pasteCode(f.code!),
      ?date,
    ];
    final section = f.legs.isEmpty
        ? l10n.tripBookingsTitle
        : l10n.tripTransportTitle;
    return '${l10n.pasteFound} ${parts.join(', ')}. '
        '${l10n.pasteGoesTo(section)}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final typed = _text.text.trim().isNotEmpty;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AmaterasuSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.pasteTitle,
            style: const TextStyle(
              color: AmaterasuColors.textPrimary,
              fontSize: AmaterasuTextSize.title,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.sm),
          Text(
            amaterasuPasteV2Enabled ? l10n.pasteIntroV2 : l10n.pasteIntro,
            style: const TextStyle(color: AmaterasuColors.textSecondary),
          ),
          const SizedBox(height: AmaterasuSpacing.md),
          if (amaterasuPasteV2Enabled) ...[
            const TripPasteConfirmationHelp(),
            const SizedBox(height: AmaterasuSpacing.md),
            Wrap(
              spacing: AmaterasuSpacing.sm,
              runSpacing: AmaterasuSpacing.sm,
              children: [
                AmaterasuButton.secondary(
                  key: const Key('paste-clipboard'),
                  icon: Icons.content_paste_rounded,
                  label: l10n.pasteFromClipboard,
                  onPressed: () => _fromClipboard(l10n),
                ),
                AmaterasuButton.secondary(
                  key: const Key('paste-pdf'),
                  icon: Icons.picture_as_pdf_outlined,
                  label: l10n.pastePdf,
                  onPressed: () => _fromPdf(l10n),
                ),
              ],
            ),
            if (_note != null)
              Text(
                _note!,
                key: const Key('paste-note'),
                style: const TextStyle(color: AmaterasuColors.accentGold),
              ),
            const SizedBox(height: AmaterasuSpacing.sm),
          ],
          TextField(
            key: const Key('paste-field'),
            controller: _text,
            autofocus: true,
            minLines: 4,
            maxLines: 10,
            maxLength: 10000,
            decoration: InputDecoration(labelText: l10n.pasteField),
            onChanged: _read,
          ),
          if (typed)
            Container(
              padding: amaterasuPasteV2Enabled
                  ? const EdgeInsets.all(AmaterasuSpacing.sm)
                  : EdgeInsets.zero,
              decoration: amaterasuPasteV2Enabled && !_found.isEmpty
                  ? BoxDecoration(
                      border: Border.all(color: AmaterasuColors.success),
                      borderRadius: BorderRadius.circular(AmaterasuRadius.md),
                    )
                  : null,
              child: Text(
                _found.isEmpty ? l10n.pasteNothing : _summary(l10n),
                key: const Key('paste-found'),
                style: const TextStyle(color: AmaterasuColors.textPrimary),
              ),
            ),
          const SizedBox(height: AmaterasuSpacing.md),
          AmaterasuButton.primary(
            key: const Key('paste-save'),
            label: l10n.pasteSave,
            onPressed: typed ? () => Navigator.pop(context, _found) : null,
          ),
        ],
      ),
    );
  }
}
