// Impalcatura comune delle pagine delle sezioni del viaggio: intestazione
// con indietro, titolo e "+" (come Hotel e alloggi), eventuali schede e
// corpo con caricamento, errore, stato vuoto oppure il contenuto; si
// ridisegna quando cambiano le scelte di Aspetto (formati di data e ora).
// Dietro interruttore (15/12/2026): cornice con intestazione allineata al
// contenuto (5b), "Aggiungi" adattivo (5h) e il tasto N per aggiungere (5g).

import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_appearance_provider.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/widgets/interaction/amaterasu_shortcuts.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_fixed_header_page.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_add_button.dart';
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
    final header = TripSectionHeader(
      tripId: tripId,
      title: title,
      subtitle: _summaryOf(),
      action: amaterasuHeaderAdd(
        context,
        keyPrefix: keyPrefix,
        label: addLabel,
        onAdd: onAdd,
      ),
    );
    final content = items.when(
      loading: () => const Center(child: AmaterasuLoader()),
      error: (_, _) => Center(
        child: Text(
          l10n.sectionsLoadError,
          style: const TextStyle(color: AmaterasuColors.textSecondary),
        ),
      ),
      data: (list) => list.isEmpty
          ? TripSectionEmpty(
              keyPrefix: keyPrefix,
              icon: emptyIcon,
              text: emptyText,
              addLabel: addLabel,
              onAdd: onAdd,
            )
          : body(list),
    );
    return Scaffold(
      backgroundColor: AmaterasuColors.surfaceDeep,
      floatingActionButton: amaterasuFloatingAdd(
        context,
        keyPrefix: keyPrefix,
        label: addLabel,
        onAdd: onAdd,
      ),
      body: SafeArea(
        child: AmaterasuShortcuts(
          onAdd: onAdd,
          child: amaterasuPageFrameEnabled
              // Header and content share the same width (step 5b).
              ? AmaterasuFixedHeaderPage(
                  maxWidth: amaterasuCardGridEnabled
                      ? AmaterasuLayout.wideMaxWidth
                      : AmaterasuLayout.listMaxWidth,
                  header: Column(children: [header, ?top]),
                  body: content,
                )
              : Column(
                  children: [
                    header,
                    ?top,
                    Expanded(child: content),
                  ],
                ),
        ),
      ),
    );
  }
}
