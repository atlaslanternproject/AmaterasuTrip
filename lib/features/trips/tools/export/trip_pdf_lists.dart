// Parti del PDF aggiunte nel giro 11 (K, 2.1.0): Bucket list (nome e
// città), Checklist condivise (voci, con ✓ per quelle fatte) e Note
// condivise (titolo e testo). Solo testo HTML protetto; le private no.

import 'package:amaterasutrip/core/files/amaterasu_print_page.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_export_data.dart';
import 'trip_pdf_parts.dart';

String _esc(String value) => amaterasuPrintEscape(value);

/// The new parts chosen in [want] ('' when none has items).
String tripPdfLists(
  TripExportData data,
  AppLocalizations l10n,
  bool Function(TripPdfPart) want,
) {
  final out = StringBuffer();
  if (want(TripPdfPart.bucket) && data.bucket.isNotEmpty) {
    out.write('<h2>${_esc(l10n.exportPdfBucketTitle)}</h2>');
    out.write(
      amaterasuPrintTable(
        [l10n.exportPdfName, l10n.exportPdfPlace],
        [
          for (final b in data.bucket) [b.name, b.city],
        ],
      ),
    );
  }
  if (want(TripPdfPart.checklists) && data.checklists.isNotEmpty) {
    out.write('<h2>${_esc(l10n.tripMoreChecklists)}</h2>');
    for (final c in data.checklists) {
      final entries = c.entries.values.toList()
        ..sort((a, b) => a.order.compareTo(b.order));
      out.write('<h3>${_esc(c.title)}</h3><ul>');
      for (final e in entries) {
        out.write('<li>${e.done ? '✓ ' : ''}${_esc(e.text)}</li>');
      }
      out.write('</ul>');
    }
  }
  if (want(TripPdfPart.notes) && data.notes.isNotEmpty) {
    out.write('<h2>${_esc(l10n.tripMoreNotes)}</h2>');
    for (final n in data.notes) {
      out.write('<h3>${_esc(n.title)}</h3>');
      final body = n.body?.trim() ?? '';
      if (body.isNotEmpty) {
        out.write('<p>${_esc(body).replaceAll('\n', '<br>')}</p>');
      }
    }
  }
  return out.toString();
}
