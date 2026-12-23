// Divide un testo lungo di Hikari in battute, sempre tra una frase e
// l'altra, senza cambiare una parola: unendo le battute con uno spazio si
// riottiene il testo di partenza.

/// Longest line before a new one starts (if a sentence allows it).
const int hikariLineLength = 160;

/// Splits [text] into lines of whole sentences, each at most [max] chars
/// when possible (a single longer sentence stays whole).
List<String> splitHikariLines(String text, {int max = hikariLineLength}) {
  final sentences = RegExp(r'[^.!?…]+[.!?…]*\s*')
      .allMatches(text.trim())
      .map((m) => m.group(0)!.trim())
      .where((s) => s.isNotEmpty);
  final lines = <String>[];
  var current = '';
  for (final s in sentences) {
    final joined = current.isEmpty ? s : '$current $s';
    if (current.isNotEmpty && joined.length > max) {
      lines.add(current);
      current = s;
    } else {
      current = joined;
    }
  }
  if (current.isNotEmpty) lines.add(current);
  return lines;
}
