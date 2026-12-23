// Pannello dell'app: sul telefono sale dal basso con la barra di
// trascinamento, su schermo largo (almeno 600 punti) è una finestra
// centrale. Uno solo per tutti i popup (docs/design/DIRETTIVE-UI.md). Con
// amaterasuCentredPopupsEnabled (passo 5f) è al centro su ogni schermo.
// Blocco B (16/12): con amaterasuLucienPopupsEnabled il contenuto sta nella
// card comune (AmaterasuPopupCard) con Hikari che esce dal bordo alto;
// [bare] per chi disegna la card da sé (la conferma).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'amaterasu_popup_card.dart';

Future<T?> showAmaterasuSheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
  bool centred = amaterasuCentredPopupsEnabled,
  HikariMood? mood = HikariMood.neutra,
  bool bare = false,
  bool dismissible = true,
  bool lucien = amaterasuLucienPopupsEnabled,
  String? line,
}) {
  if (lucien) {
    return showDialog<T>(
      context: context,
      barrierDismissible: dismissible,
      barrierColor: AmaterasuColors.popupVeil,
      builder: (dialogContext) => Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        // The card draws its own edge: none from the dialog theme.
        shape: const RoundedRectangleBorder(),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AmaterasuLayout.popupMaxWidth,
          ),
          // Lancio 2.0.0: with big text the card can be taller than the
          // screen, so it scrolls; when it fits nothing changes (no clip,
          // the shadow stays whole).
          child: bare
              ? SingleChildScrollView(
                  clipBehavior: Clip.none,
                  child: builder(dialogContext),
                )
              : AmaterasuPopupCard(
                  mood: mood,
                  line: line,
                  padding: EdgeInsets.zero,
                  content: Flexible(child: builder(dialogContext)),
                ),
        ),
      ),
    );
  }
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
