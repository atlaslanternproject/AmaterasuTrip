// Parte di TripSectionList: pannello "info" a destra sul computer (passo
// 6w, amaterasuInfoPanelEnabled). Il tocco su una card la mostra nel
// pannello accanto all'elenco; senza selezione una riga di Hikari. Nessuna
// mappa né foto si carica da sola (costi Google): restano al tocco. Blocco
// C (amaterasuInfoSheetEnabled): nel pannello la scheda completa
// (TripSectionDetail), le frecce su e giù passano all'elemento vicino.

part of 'trip_section_list.dart';

extension _TripSectionListInfo<T extends TripSectionItem>
    on _TripSectionListState<T> {
  Widget _withInfoPanel(
    String keyPrefix,
    List<T> items,
    TripSectionView view,
    List<Widget> header,
    String Function(T item)? groupOf,
  ) => LayoutBuilder(
    builder: (context, box) {
      if (AmaterasuLayout.formatOf(MediaQuery.sizeOf(context).width) !=
          AmaterasuFormat.desktop) {
        return _body(keyPrefix, items, view, header, null, groupOf);
      }
      final selected = items.where((i) => i.id == _selected).firstOrNull;
      void select(T item) => _select(item.id);
      final row = Row(
        // Blocco C: il pannello è alto quanto la pagina (tavola Desktop).
        crossAxisAlignment: amaterasuInfoSheetEnabled && box.hasBoundedHeight
            ? CrossAxisAlignment.stretch
            : CrossAxisAlignment.start,
        children: [
          Expanded(
            child: _body(keyPrefix, items, view, header, select, groupOf),
          ),
          Container(
            key: Key('$keyPrefix-info-panel'),
            width: AmaterasuLayout.infoPanelWidth,
            decoration: BoxDecoration(
              color: amaterasuInfoSheetEnabled
                  ? AmaterasuColors.surfaceSheet
                  : null,
              border: Border(
                left: BorderSide(
                  color: amaterasuInfoSheetEnabled
                      ? AmaterasuColors.borderWarm
                      : AmaterasuColors.borderAccent,
                ),
              ),
            ),
            child: selected == null
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AmaterasuSpacing.lg),
                      child: amaterasuInfoSheetEnabled
                          ? AmaterasuHikariNote(
                              text: AppLocalizations.of(
                                context,
                              )!.sectionsInfoPanelHikari,
                            )
                          : Text(
                              AppLocalizations.of(
                                context,
                              )!.sectionsInfoPanelEmpty,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: AmaterasuColors.textSecondary,
                              ),
                            ),
                    ),
                  )
                : SingleChildScrollView(
                    padding: const EdgeInsets.all(AmaterasuSpacing.md),
                    child: KeyedSubtree(
                      key: Key('$keyPrefix-info-${selected.id}'),
                      child: amaterasuInfoSheetEnabled
                          ? _detail(selected, null)
                          : _item(selected),
                    ),
                  ),
          ),
        ],
      );
      if (!amaterasuInfoSheetEnabled) return row;
      // Frecce su e giù: l'elemento vicino nel pannello.
      void step(int by) {
        if (items.isEmpty) return;
        final at = items.indexWhere((i) => i.id == _selected);
        final next = (at < 0 ? 0 : at + by).clamp(0, items.length - 1);
        _select(items[next].id);
      }

      return CallbackShortcuts(
        bindings: {
          const SingleActivator(LogicalKeyboardKey.arrowDown): () => step(1),
          const SingleActivator(LogicalKeyboardKey.arrowUp): () => step(-1),
        },
        child: Focus(autofocus: true, child: row),
      );
    },
  );
}
