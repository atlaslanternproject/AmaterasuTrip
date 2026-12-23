// Pagina con intestazione fissa e contenuto che scorre (passo 5b): margini e
// larghezza massima dal formato (AmaterasuLayout); intestazione ed elenco
// leggono lo stesso "inset" (AmaterasuPageInset) e restano allineati.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';

/// Horizontal margin of the page, read by the header and the lists.
class AmaterasuPageInset extends InheritedWidget {
  const AmaterasuPageInset({
    super.key,
    required this.horizontal,
    required super.child,
  });

  final double horizontal;

  /// The margin of the page around [context] (16 when there is none).
  static double of(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<AmaterasuPageInset>()
          ?.horizontal ??
      AmaterasuLayout.pagePadding(0);

  @override
  bool updateShouldNotify(AmaterasuPageInset oldWidget) =>
      horizontal != oldWidget.horizontal;
}

class AmaterasuFixedHeaderPage extends StatelessWidget {
  const AmaterasuFixedHeaderPage({
    super.key,
    required this.header,
    required this.body,
    this.maxWidth = AmaterasuLayout.listMaxWidth,
  });

  final Widget header;

  /// The scrolling content (it fills the rest of the page).
  final Widget body;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    Widget limit(Widget child) => Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
    return AmaterasuPageInset(
      horizontal: AmaterasuLayout.pagePadding(width),
      child: Column(
        children: [
          limit(header),
          Expanded(child: limit(body)),
        ],
      ),
    );
  }
}
