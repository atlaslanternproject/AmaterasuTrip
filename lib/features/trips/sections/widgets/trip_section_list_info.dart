// Parte di TripSectionList: pannello "info" a destra sul computer (passo
// 6w, amaterasuInfoPanelEnabled). Il tocco su una card la mostra nel
// pannello accanto all'elenco; senza selezione una riga di Hikari. Nessuna
// mappa né foto si carica da sola (costi Google): restano al tocco.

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
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: _body(keyPrefix, items, view, header, select, groupOf),
          ),
          Container(
            key: Key('$keyPrefix-info-panel'),
            width: AmaterasuLayout.infoPanelWidth,
            decoration: const BoxDecoration(
              border: Border(
                left: BorderSide(color: AmaterasuColors.borderAccent),
              ),
            ),
            child: selected == null
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AmaterasuSpacing.lg),
                      child: Text(
                        AppLocalizations.of(context)!.sectionsInfoPanelEmpty,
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
                      child: _item(selected),
                    ),
                  ),
          ),
        ],
      );
    },
  );
}
