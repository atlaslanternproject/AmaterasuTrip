// Cornice unica dei popup "Nuovo" a passi (giro 16, punto 6): stesso fondo,
// stesso bordo ambra del tema dei popup, stessi margini e la stessa
// larghezza massima per Nuova idea, Nuovo acquisto, Nuova spesa e gli
// altri editor delle sezioni.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'amaterasu_unsaved_guard.dart';

class AmaterasuNewDialog extends StatelessWidget {
  const AmaterasuNewDialog({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final narrow =
        MediaQuery.sizeOf(context).width < AmaterasuLayout.tabletFrom;
    // Giro 20 (punto 3): it asks before throwing away what was written.
    return AmaterasuUnsavedGuard(
      outside: true,
      child: Dialog(
        key: const Key('new-dialog'),
        backgroundColor: AmaterasuColors.surfaceCard,
        insetPadding: EdgeInsets.all(
          narrow ? AmaterasuSpacing.md : AmaterasuSpacing.lg,
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AmaterasuLayout.formMaxWidth,
          ),
          child: child,
        ),
      ),
    );
  }
}
