// Viaggio in testa al report e link dei ricordi (cartella del viaggio e
// album), separati da trip_pdf_summary.dart per restare sotto le 200
// righe. Solo testo HTML protetto, nessun dato salvato.

import 'package:amaterasutrip/core/files/amaterasu_print_page.dart';
import 'package:amaterasutrip/features/trips/memories/models/trip_memory.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// Trip fields shown at the top.
class TripPdfTrip {
  const TripPdfTrip({
    required this.name,
    required this.destination,
    required this.start,
    required this.end,
    this.folderUrl,
  });

  final String name, destination;
  final DateTime start, end;

  /// Google Drive folder of the trip (memories), if any.
  final String? folderUrl;
}

String _esc(String value) => amaterasuPrintEscape(value);

String _link(String url, String label) {
  final ok = url.startsWith('https://') || url.startsWith('http://');
  return ok ? '<a href="${_esc(url)}">${_esc(label)}</a>' : _esc(label);
}

/// The memories list ('' when there is nothing to show).
String tripPdfMemories(
  TripPdfTrip trip,
  List<TripMemory> memories,
  AppLocalizations l10n,
) {
  final albums = memories.where((m) => m.isAlbum && m.url != null);
  final folder = trip.folderUrl;
  if (folder == null && albums.isEmpty) return '';
  final out = StringBuffer('<h2>${_esc(l10n.tripMoreMemories)}</h2><ul>');
  if (folder != null) {
    out.write(
      '<li>${_link(folder, l10n.exportPdfFolder)}: ${_esc(folder)}</li>',
    );
  }
  for (final a in albums) {
    out.write('<li>${_link(a.url!, a.title ?? a.url!)}: ${_esc(a.url!)}</li>');
  }
  out.write('</ul>');
  return out.toString();
}
