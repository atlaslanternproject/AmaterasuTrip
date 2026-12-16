// Cornice UNICA delle finestre dei moduli approvati (giro 2, blocco D): a
// interruttore spento è la stessa AlertDialog di prima, con gli stessi
// parametri; acceso è la card comune dei popup con Hikari in testa.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'amaterasu_popup_card.dart';

class AmaterasuDialogFrame extends StatelessWidget {
  const AmaterasuDialogFrame({
    super.key,
    this.mood = HikariMood.neutra,
    this.title,
    this.content,
    this.actions,
    this.icon,
    this.backgroundColor,
    this.surfaceTintColor,
    this.elevation,
    this.shape,
    this.titlePadding,
    this.contentPadding,
    this.actionsPadding,
    this.insetPadding,
    this.scrollable = false,
  });

  /// Hikari's expression when the new look is on.
  final HikariMood mood;
  final Widget? title;
  final Widget? content;
  final List<Widget>? actions;
  final Widget? icon;
  final Color? backgroundColor;
  final Color? surfaceTintColor;
  final double? elevation;
  final ShapeBorder? shape;
  final EdgeInsetsGeometry? titlePadding;
  final EdgeInsetsGeometry? contentPadding;
  final EdgeInsetsGeometry? actionsPadding;
  final EdgeInsets? insetPadding;
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    if (!amaterasuModuliApprovati2Enabled) {
      return AlertDialog(
        icon: icon,
        backgroundColor: backgroundColor,
        surfaceTintColor: surfaceTintColor,
        elevation: elevation,
        shape: shape,
        titlePadding: titlePadding,
        contentPadding: contentPadding,
        actionsPadding: actionsPadding,
        insetPadding: insetPadding,
        scrollable: scrollable,
        title: title,
        content: content,
        actions: actions,
      );
    }
    final head = title;
    final body = content;
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      shadowColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      shape: const RoundedRectangleBorder(),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AmaterasuLayout.popupMaxWidth,
        ),
        child: AmaterasuPopupCard(
          mood: mood,
          content: Flexible(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (head != null)
                    DefaultTextStyle.merge(
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AmaterasuColors.textPrimary,
                        fontFamily: AmaterasuFonts.title,
                        fontSize: AmaterasuTextSize.number,
                        fontWeight: FontWeight.w700,
                      ),
                      child: head,
                    ),
                  if (head != null && body != null)
                    const SizedBox(height: AmaterasuSpacing.sm2),
                  ?body,
                ],
              ),
            ),
          ),
          actions: actions ?? const [],
        ),
      ),
    );
  }
}
