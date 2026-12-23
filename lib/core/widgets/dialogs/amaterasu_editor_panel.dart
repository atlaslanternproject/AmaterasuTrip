// Editor a misura di schermo (passo 5e del 15/12/2026, dietro
// amaterasuSidePanelEditorsEnabled): sul telefono a tutto schermo, sul
// computer un pannello che entra da destra (largo formMaxWidth) e lascia
// vedere la pagina sotto. Il tablet resta con la finestra centrale di oggi.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_motion.dart';

/// Whether [context] opens editors as a full page or a side panel.
bool amaterasuEditorPanelFits(BuildContext context) =>
    AmaterasuLayout.formatOf(MediaQuery.sizeOf(context).width) !=
    AmaterasuFormat.tablet;

/// Opens [editor] full screen (phone) or as a right panel (computer); it
/// closes with Navigator.pop like the dialog of today.
Future<T?> showAmaterasuEditorPanel<T>(BuildContext context, Widget editor) {
  final format = AmaterasuLayout.formatOf(MediaQuery.sizeOf(context).width);
  if (format == AmaterasuFormat.phone) {
    return showDialog<T>(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog.fullscreen(
        backgroundColor: AmaterasuColors.surfaceCard,
        child: SafeArea(child: editor),
      ),
    );
  }
  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black54,
    transitionDuration: AmaterasuMotion.fast,
    pageBuilder: (_, _, _) => Align(
      alignment: AlignmentDirectional.centerEnd,
      child: Material(
        key: const Key('amaterasu-editor-panel'),
        color: AmaterasuColors.surfaceCard,
        child: SizedBox(
          width: AmaterasuLayout.formMaxWidth,
          height: double.infinity,
          child: SafeArea(child: editor),
        ),
      ),
    ),
    transitionBuilder: (_, animation, _, child) => SlideTransition(
      position: Tween(
        begin: const Offset(1, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOut)),
      child: child,
    ),
  );
}
