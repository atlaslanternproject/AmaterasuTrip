// Pannello dell'app: sul telefono sale dal basso con la barra di
// trascinamento, su schermo largo (almeno 600 punti) è una finestra
// centrale. Uno solo per tutti i popup (docs/design/DIRETTIVE-UI.md). Con
// amaterasuCentredPopupsEnabled (passo 5f) è al centro su ogni schermo.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';

Future<T?> showAmaterasuSheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
  bool centred = amaterasuCentredPopupsEnabled,
}) {
  if (!centred &&
      MediaQuery.sizeOf(context).width < AmaterasuLayout.tabletFrom) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      useSafeArea: true,
      backgroundColor: AmaterasuColors.surfaceCard,
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
        ),
        child: builder(sheetContext),
      ),
    );
  }
  return showDialog<T>(
    context: context,
    builder: (dialogContext) => Dialog(
      backgroundColor: AmaterasuColors.surfaceCard,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AmaterasuLayout.popupMaxWidth,
        ),
        child: builder(dialogContext),
      ),
    ),
  );
}
