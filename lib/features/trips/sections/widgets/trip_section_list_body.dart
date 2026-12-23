// Parte di TripSectionList: il corpo dell'elenco. Oggi una colonna larga al
// massimo 820 punti con titoli di gruppo facoltativi. Con
// amaterasuCardGridEnabled (passo 5c del 15/12/2026) le card senza gruppi
// vanno in righe da 1, 2 o 3 secondo la larghezza.

part of 'trip_section_list.dart';

extension _TripSectionListBody<T extends TripSectionItem>
    on _TripSectionListState<T> {
  Widget _body(
    String keyPrefix,
    List<T> items,
    TripSectionView view,
    List<Widget> header,
    void Function(T item)? onOpen,
    String Function(T item)? groupOf,
  ) {
    if (!amaterasuCardGridEnabled ||
        view != TripSectionView.cards ||
        groupOf != null) {
      return _list(keyPrefix, items, view, header, onOpen, groupOf);
    }
    return LayoutBuilder(
      builder: (context, box) {
        final width = math.min(box.maxWidth, AmaterasuLayout.wideMaxWidth);
        // Ottavo giro, blocco E: cards at least 360 px wide.
        final columns = amaterasuCardStretteEnabled
            ? AmaterasuLayout.cardColumnsMin(width)
            : AmaterasuLayout.cardColumns(width);
        return columns == 1
            ? _list(keyPrefix, items, view, header, onOpen, groupOf)
            : _grid(keyPrefix, items, header, onOpen, columns);
      },
    );
  }

  /// One item: highlighted when marked, a button when it opens.
  Widget _entry(String keyPrefix, T item, void Function(T item)? open) =>
      _marked(
        item,
        open == null
            ? _item(item)
            // Read as a button by screen readers (step 4a).
            : Semantics(
                button: true,
                child: AmaterasuHover(
                  radius: AmaterasuRadius.legacy18,
                  child: GestureDetector(
                    key: Key('$keyPrefix-open-${item.id}'),
                    behavior: HitTestBehavior.opaque,
                    onTap: () => open(item),
                    child: _item(item),
                  ),
                ),
              ),
      );

  Widget _grid(
    String keyPrefix,
    List<T> items,
    List<Widget> header,
    void Function(T item)? onOpen,
    int columns,
  ) {
    final rows = (items.length / columns).ceil();
    return Align(
      alignment: AmaterasuLayout.listAlignment,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AmaterasuLayout.wideMaxWidth,
        ),
        child: ListView.separated(
          key: Key('$keyPrefix-list'),
          controller: _scroll,
          // Sesto giro (medio 9): room under the last card for the "+".
          padding: const EdgeInsets.fromLTRB(
            AmaterasuSpacing.md,
            AmaterasuSpacing.xs,
            AmaterasuSpacing.md,
            amaterasuVerificaEnabled
                ? AmaterasuSpacing.aboveBottomBar
                : AmaterasuSpacing.xl,
          ),
          itemCount: rows + 1,
          separatorBuilder: (_, index) =>
              SizedBox(height: index == 0 ? 0 : AmaterasuSpacing.sm2),
          itemBuilder: (context, index) {
            if (index == 0) return _top(header);
            final first = (index - 1) * columns;
            return Row(
              key: Key('$keyPrefix-grid-row-${index - 1}'),
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var c = 0; c < columns; c++) ...[
                  if (c > 0) const SizedBox(width: AmaterasuSpacing.sm2),
                  Expanded(
                    child: first + c < items.length
                        ? _entry(keyPrefix, items[first + c], onOpen)
                        : const SizedBox.shrink(),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _list(
    String keyPrefix,
    List<T> items,
    TripSectionView view,
    List<Widget> header,
    void Function(T item)? onOpen,
    String Function(T item)? groupOf,
  ) => Align(
    alignment: AmaterasuLayout.listAlignment,
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: AmaterasuLayout.listMaxWidth),
      child: ListView.separated(
        key: Key('$keyPrefix-list'),
        controller: _scroll,
        padding: const EdgeInsets.fromLTRB(
          AmaterasuSpacing.md,
          AmaterasuSpacing.xs,
          AmaterasuSpacing.md,
          amaterasuVerificaEnabled
              ? AmaterasuSpacing.aboveBottomBar
              : AmaterasuSpacing.xl,
        ),
        itemCount: items.length + 1,
        separatorBuilder: (_, index) => SizedBox(
          height: index == 0 ? 0 : (view == TripSectionView.details ? 8 : 12),
        ),
        itemBuilder: (context, index) {
          if (index == 0) return _top(header);
          final item = items[index - 1];
          final child = _entry(keyPrefix, item, onOpen);
          final group = groupOf?.call(item);
          if (group == null ||
              (index > 1 && groupOf!(items[index - 2]) == group)) {
            return child;
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  top: AmaterasuSpacing.sm,
                  bottom: AmaterasuSpacing.sm,
                ),
                child: Text(
                  group,
                  key: Key('$keyPrefix-group-$group'),
                  style: const TextStyle(
                    color: AmaterasuColors.accentGold,
                    fontSize: AmaterasuTextSize.legacy16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              child,
            ],
          );
        },
      ),
    ),
  );
}

/// Giro 11 (C2): the notes on top, then the standard space before the
/// first card (before, the two touched), only when they show something.
Widget _top(List<Widget> header) {
  final stack = AmaterasuBlockStack(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: header,
  );
  return amaterasuEditorCentraleEnabled
      ? AmaterasuGapAfter(child: stack)
      : stack;
}
