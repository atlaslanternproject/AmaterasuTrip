// Riga "sinistra che si allarga + destra fissa" (lancio 2.0.0): come una
// Row con Expanded a sinistra, finché la parte sinistra ci sta almeno nella
// sua larghezza minima; altrimenti la destra scende sotto, allineata a
// destra. Nato per "Filtri" + Card / Elenco sui telefoni stretti.

import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

class AmaterasuFitRow extends MultiChildRenderObjectWidget {
  AmaterasuFitRow({
    super.key,
    required Widget start,
    required Widget end,
    this.gap = 0,
    this.runGap = 8,
  }) : super(children: [start, end]);

  /// Space between the two parts in one row.
  final double gap;

  /// Space between the two rows when the end part goes below.
  final double runGap;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      RenderAmaterasuFitRow(gap, runGap);

  @override
  void updateRenderObject(BuildContext context, RenderAmaterasuFitRow renderObject) {
    renderObject
      ..gap = gap
      ..runGap = runGap;
  }
}

class _FitRowData extends ContainerBoxParentData<RenderBox> {}

class RenderAmaterasuFitRow extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _FitRowData>,
        RenderBoxContainerDefaultsMixin<RenderBox, _FitRowData> {
  RenderAmaterasuFitRow(this._gap, this._runGap);

  double _gap, _runGap;
  set gap(double v) {
    if (v == _gap) return;
    _gap = v;
    markNeedsLayout();
  }

  set runGap(double v) {
    if (v == _runGap) return;
    _runGap = v;
    markNeedsLayout();
  }

  /// True after layout when the end part went below.
  bool stacked = false;

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _FitRowData) child.parentData = _FitRowData();
  }

  @override
  void performLayout() {
    final start = firstChild!, end = lastChild!;
    final width = constraints.maxWidth;
    end.layout(BoxConstraints(maxWidth: width), parentUsesSize: true);
    final room = width - end.size.width - _gap;
    stacked = room < start.getMinIntrinsicWidth(double.infinity);
    final sd = start.parentData! as _FitRowData;
    final ed = end.parentData! as _FitRowData;
    if (!stacked) {
      start.layout(BoxConstraints(maxWidth: room), parentUsesSize: true);
      final h = math.max(start.size.height, end.size.height);
      sd.offset = Offset(0, (h - start.size.height) / 2);
      ed.offset = Offset(width - end.size.width, (h - end.size.height) / 2);
      size = constraints.constrain(Size(width, h));
      return;
    }
    start.layout(BoxConstraints(maxWidth: width), parentUsesSize: true);
    sd.offset = Offset.zero;
    ed.offset = Offset(width - end.size.width, start.size.height + _runGap);
    size = constraints.constrain(
      Size(width, start.size.height + _runGap + end.size.height),
    );
  }

  @override
  double computeMinIntrinsicWidth(double height) => math.max(
    firstChild!.getMinIntrinsicWidth(height),
    lastChild!.getMinIntrinsicWidth(height),
  );

  @override
  double computeMaxIntrinsicWidth(double height) =>
      firstChild!.getMaxIntrinsicWidth(height) +
      _gap +
      lastChild!.getMaxIntrinsicWidth(height);

  @override
  double computeMinIntrinsicHeight(double width) =>
      firstChild!.getMinIntrinsicHeight(width) +
      _runGap +
      lastChild!.getMinIntrinsicHeight(width);

  @override
  double computeMaxIntrinsicHeight(double width) =>
      computeMinIntrinsicHeight(width);

  @override
  void paint(PaintingContext context, Offset offset) =>
      defaultPaint(context, offset);

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      defaultHitTestChildren(result, position: position);
}
