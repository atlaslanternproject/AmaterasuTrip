// Copertine pronte del nuovo viaggio (tavola NuovoViaggio3): otto sfumature
// nei toni del tema, dall'alto a sinistra al basso a destra (160 gradi).
// I nomi stanno in lib/l10n (createTripCover<Nome>).

import 'package:flutter/material.dart';

enum AmaterasuCoverPreset {
  dawn(Color(0xFFF0C068), Color(0xFFE0763A)),
  sunset(Color(0xFFE0763A), Color(0xFF5A2418)),
  sea(Color(0xFF5FA3B8), Color(0xFF1E3B4A)),
  mountain(Color(0xFF8FA58A), Color(0xFF2E3A2C)),
  city(Color(0xFF7A6E8E), Color(0xFF2A2238)),
  night(Color(0xFF3A3460), Color(0xFF100C0A)),
  sakura(Color(0xFFE8A7B5), Color(0xFF8A4A5A)),
  sand(Color(0xFFE6CFA2), Color(0xFF9A7A4A));

  const AmaterasuCoverPreset(this.from, this.to);

  final Color from;
  final Color to;

  LinearGradient get gradient => LinearGradient(
    begin: const Alignment(-0.35, -1),
    end: const Alignment(0.35, 1),
    colors: [from, to],
  );
}
