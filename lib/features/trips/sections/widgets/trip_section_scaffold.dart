// Impalcatura comune delle pagine delle sezioni del viaggio: intestazione
// con indietro, titolo e "+" (come Hotel e alloggi), eventuali schede e
// corpo con caricamento, errore, stato vuoto oppure il contenuto; si
// ridisegna quando cambiano le scelte di Aspetto (formati di data e ora).
// Dietro interruttore (15/12/2026): cornice con intestazione allineata al
// contenuto (5b), "Aggiungi" adattivo (5h) e il tasto N per aggiungere (5g).
// Dal quinto giro passa per la pagina a elenco comune (AmaterasuListPage).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_appearance_provider.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_list_page.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_add_button.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:amaterasutrip/features/trips/providers/trip_can_provider.dart';
import 'trip_section_add_choices.dart';
import 'trip_section_empty.dart';
import 'trip_section_header.dart';

class TripSectionScaffold<T> extends ConsumerWidget {
  const TripSectionScaffold({
    super.key,
    required this.tripId,
    required this.keyPrefix,
    required this.title,
    required this.addLabel,
    required this.onAdd,
    required this.items,
    required this.emptyIcon,
    required this.emptyText,
    required this.body,
    this.top,
    this.lead,
    this.bodyWhenEmpty = false,
    this.searchesPlaces = false,
    this.summary,
  });

  final String tripId;
  final String keyPrefix;
  final String title;
  final String addLabel;
  final VoidCallback onAdd;
  final AsyncValue<List<T>> items;
  final IconData emptyIcon;
  final String emptyText;
  final Widget Function(List<T> items) body;

  /// Shown above the content and the empty state (e.g. tabs).
  final Widget? top;

  /// Giro 11 (A2): content above the empty state that scrolls with it;
  /// with items the page puts it in its own list header.
  final Widget? lead;

  /// Giro 11 (A3): see AmaterasuListPage.bodyWhenEmpty.
  final bool bodyWhenEmpty;

  /// The section searches places: "+" asks how to add (step 6d).
  final bool searchesPlaces;

  /// Riga sotto il titolo con i conteggi (blocco D, tavola Sezione).
  final String Function(List<T> items)? summary;

  Widget? _summaryOf() {
    final list = items.value;
    if (!amaterasuSectionsV2Enabled || summary == null || list == null) {
      return null;
    }
    if (list.isEmpty) return null;
    return Text(
      summary!(list),
      key: Key('$keyPrefix-summary'),
      style: const TextStyle(color: AmaterasuColors.textSecondary),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final onAdd = amaterasuAddChoicesEnabled && searchesPlaces
        ? () => tripSectionAddWithChoices(context, this.onAdd, title: addLabel)
        : this.onAdd;
    // Redraw when the appearance choices change (date and time formats).
    ref.watch(amaterasuAppearanceProvider);
    // Giro 11 (G, 2.1.0): "Solo lettura" does not see Aggiungi.
    final canAdd = ref.watch(tripCanProvider((tripId, TripAction.addEdit)));
    final header = TripSectionHeader(
      tripId: tripId,
      title: title,
      subtitle: _summaryOf(),
      action: canAdd
          ? amaterasuHeaderAdd(
              context,
              keyPrefix: keyPrefix,
              label: addLabel,
              onAdd: onAdd,
            )
          : null,
    );
    // The common list page (quinto giro, blocco E): same look as before.
    return AmaterasuListPage<T>(
      header: header,
      top: top,
      emptyLead: lead,
      bodyWhenEmpty: bodyWhenEmpty,
      items: items,
      errorText: l10n.sectionsLoadError,
      onAdd: canAdd ? onAdd : null,
      floatingAdd: canAdd
          ? amaterasuFloatingAdd(
              context,
              keyPrefix: keyPrefix,
              label: addLabel,
              onAdd: onAdd,
            )
          : null,
      maxWidth: amaterasuCardGridEnabled
          ? AmaterasuLayout.wideMaxWidth
          : AmaterasuLayout.listMaxWidth,
      empty: TripSectionEmpty(
        keyPrefix: keyPrefix,
        icon: emptyIcon,
        text: emptyText,
        addLabel: addLabel,
        onAdd: onAdd,
        inline: lead != null,
      ),
      body: body,
    );
  }
}
