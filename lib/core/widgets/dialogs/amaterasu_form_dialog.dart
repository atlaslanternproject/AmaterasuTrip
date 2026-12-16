// Finestra con titolo, contenuto e pulsanti (blocco I): l'unico punto da cui
// le pagine aprono una finestra di questo tipo, così l'aspetto si cambia in
// un posto solo. Spento il blocco B disegna la stessa AlertDialog che ogni
// pagina scriveva a mano; con amaterasuLucienPopupsEnabled è la card comune
// dei popup con Hikari in testa e i pulsanti al centro.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'amaterasu_sheet.dart';

/// Opens a dialog with [title], [content] and [actions]; every builder gets
/// the dialog context (to close it with Navigator.pop).
Future<T?> showAmaterasuFormDialog<T>(
  BuildContext context, {
  required Widget Function(BuildContext dialogContext) title,
  required Widget Function(BuildContext dialogContext) content,
  required List<Widget> Function(BuildContext dialogContext) actions,
  Key? key,
  Color? backgroundColor,
  ShapeBorder? shape,
  bool barrierDismissible = true,
  HikariMood mood = HikariMood.neutra,
}) {
  if (amaterasuLucienPopupsEnabled) {
    return showAmaterasuSheet<T>(
      context,
      mood: mood,
      dismissible: barrierDismissible,
      builder: (dialogContext) => Padding(
        key: key,
        padding: const EdgeInsets.all(AmaterasuSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DefaultTextStyle.merge(
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AmaterasuColors.textPrimary,
                fontFamily: AmaterasuFonts.title,
                fontSize: AmaterasuTextSize.number,
                fontWeight: FontWeight.w700,
              ),
              child: title(dialogContext),
            ),
            const SizedBox(height: AmaterasuSpacing.sm2),
            Flexible(
              child: SingleChildScrollView(child: content(dialogContext)),
            ),
            const SizedBox(height: AmaterasuSpacing.md),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: AmaterasuSpacing.sm,
              runSpacing: AmaterasuSpacing.sm,
              children: actions(dialogContext),
            ),
          ],
        ),
      ),
    );
  }
  return showDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: (dialogContext) => AlertDialog(
      key: key,
      backgroundColor: backgroundColor,
      shape: shape,
      title: title(dialogContext),
      content: content(dialogContext),
      actions: actions(dialogContext),
    ),
  );
}
