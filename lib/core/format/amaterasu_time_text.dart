// Giro 20 (punto 9): legge un'ora scritta a mano. "2130", "21.30" e "9:5"
// diventano 21:30 e 09:05 quando è chiaro; un'ora impossibile non diventa
// mai "nessuna ora" in silenzio: chi la usa mostra l'errore sotto il campo.

/// What was written in a time field.
sealed class AmaterasuTimeText {
  const AmaterasuTimeText();

  /// "HH:MM", null when empty; throws nothing: invalid is [AmaterasuTimeBad].
  static AmaterasuTimeText of(String written) {
    final t = written.trim();
    if (t.isEmpty) return const AmaterasuTimeEmpty();
    int? h, m;
    final parts = RegExp(r'^(\d{1,2})\s*[:.h,]\s*(\d{1,2})$').firstMatch(t);
    if (parts != null) {
      h = int.parse(parts.group(1)!);
      m = int.parse(parts.group(2)!);
    } else if (RegExp(r'^\d{3,4}$').hasMatch(t)) {
      h = int.parse(t.substring(0, t.length - 2));
      m = int.parse(t.substring(t.length - 2));
    } else if (RegExp(r'^\d{1,2}$').hasMatch(t)) {
      h = int.parse(t);
      m = 0;
    }
    if (h == null || m == null || h > 23 || m > 59) {
      return const AmaterasuTimeBad();
    }
    return AmaterasuTimeOk(
      '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}',
    );
  }
}

class AmaterasuTimeEmpty extends AmaterasuTimeText {
  const AmaterasuTimeEmpty();
}

class AmaterasuTimeBad extends AmaterasuTimeText {
  const AmaterasuTimeBad();
}

class AmaterasuTimeOk extends AmaterasuTimeText {
  const AmaterasuTimeOk(this.value);

  /// Always "HH:MM".
  final String value;
}
