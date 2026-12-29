// Colore del titolo di un elemento nelle card e nelle righe delle sezioni:
// crema di solito, barrato quando è comprato, fatto o annullato. Giro 20
// (S72): il barrato è grigio chiaro e leggibile, non spento.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';

Color tripSectionTitleColor(bool inactive) => !inactive
    ? AmaterasuColors.textCream
    : amaterasuPuntiMinoriEnabled
    ? AmaterasuColors.textSecondary
    : AmaterasuColors.textMuted;
