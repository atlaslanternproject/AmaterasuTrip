// Menu "⋮" degli strumenti di una pagina (giro 11, D1): stesso posto e
// stesso aspetto del menu di Spese (Aggiorna), accanto al "+"
// nell'intestazione. Ogni voce: chiave, nome e cosa fa.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';

typedef AmaterasuPageMenuItem = (String key, String label, VoidCallback onTap);

class AmaterasuPageMenu extends StatelessWidget {
  const AmaterasuPageMenu({
    super.key,
    required this.menuKey,
    required this.items,
  });

  final String menuKey;
  final List<AmaterasuPageMenuItem> items;

  @override
  Widget build(BuildContext context) => PopupMenuButton<int>(
    key: Key(menuKey),
    color: AmaterasuColors.surfaceCard,
    icon: const Icon(
      Icons.more_vert_rounded,
      color: AmaterasuColors.textPrimary,
    ),
    onSelected: (i) => items[i].$3(),
    itemBuilder: (_) => [
      for (final (i, item) in items.indexed)
        PopupMenuItem<int>(key: Key(item.$1), value: i, child: Text(item.$2)),
    ],
  );
}
