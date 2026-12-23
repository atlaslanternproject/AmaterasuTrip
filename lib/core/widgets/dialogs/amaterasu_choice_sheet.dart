// Scelte rapide (valuta, fuso, foto, copertina, viaggiatore...) in un solo
// punto (giro 11, C1): con amaterasuEditorCentraleEnabled sono il popup
// comune al centro, anche sul telefono; spento resta il pannello dal basso
// di prima, con gli stessi parametri.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'amaterasu_sheet.dart';

Future<T?> showAmaterasuChoiceSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  Color? backgroundColor,
  bool isScrollControlled = false,
  bool? showDragHandle,
  bool useSafeArea = false,
  bool useRootNavigator = false,
  ShapeBorder? shape,
}) {
  if (amaterasuEditorCentraleEnabled) {
    return showAmaterasuSheet<T>(
      context,
      lucien: true,
      mood: HikariMoods.choice,
      builder: builder,
    );
  }
  return showModalBottomSheet<T>(
    context: context,
    builder: builder,
    backgroundColor: backgroundColor,
    isScrollControlled: isScrollControlled,
    showDragHandle: showDragHandle,
    useSafeArea: useSafeArea,
    useRootNavigator: useRootNavigator,
    shape: shape,
  );
}
