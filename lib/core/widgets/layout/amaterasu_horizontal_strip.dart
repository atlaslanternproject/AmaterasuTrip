// Striscia orizzontale comune (1.91.0): giorni dell'Itinerario, ore del
// Meteo. Si scorre con il dito, tenendo premuto e trascinando con il mouse
// o il trackpad, con la rotella (anche verticale) e con le frecce ai lati,
// che spostano di qualche elemento e si spengono agli estremi. L'elemento
// scelto ([selected]) resta sempre in vista.

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

class AmaterasuHorizontalStrip extends StatefulWidget {
  const AmaterasuHorizontalStrip({
    super.key,
    required this.keyPrefix,
    required this.height,
    required this.children,
    this.selected,
    this.previousLabel,
    this.nextLabel,
    this.padding = const EdgeInsets.symmetric(horizontal: AmaterasuSpacing.xs),
  });

  /// Keys: `prefix-strip`, `prefix-strip-prev`, `prefix-strip-next`.
  final String keyPrefix;
  final double height;
  final List<Widget> children;

  /// Index of the chosen child, kept in view.
  final int? selected;
  final String? previousLabel, nextLabel;
  final EdgeInsets padding;

  @override
  State<AmaterasuHorizontalStrip> createState() => _StripState();
}

class _StripState extends State<AmaterasuHorizontalStrip> {
  final _scroll = ScrollController();
  final _keys = <int, GlobalKey>{};

  /// Lancio 2.0.0: the scroll view keeps its state (and its position) when
  /// the fade wraps it or goes away.
  final _viewKey = GlobalKey();
  bool _canBack = false, _canForward = false;

  GlobalKey _keyOf(int i) => _keys.putIfAbsent(i, GlobalKey.new);

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_update);
    WidgetsBinding.instance.addPostFrameCallback((_) => _reveal());
  }

  @override
  void didUpdateWidget(AmaterasuHorizontalStrip old) {
    super.didUpdateWidget(old);
    if (old.selected != widget.selected) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _reveal());
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  /// Arrows on only where there is something to reach.
  void _update() {
    if (!_scroll.hasClients) return;
    final p = _scroll.position;
    final back = p.pixels > p.minScrollExtent + 1;
    final forward = p.pixels < p.maxScrollExtent - 1;
    if (back != _canBack || forward != _canForward) {
      setState(() {
        _canBack = back;
        _canForward = forward;
      });
    }
  }

  void _reveal() {
    if (!mounted) return;
    final i = widget.selected;
    final target = i == null ? null : _keys[i]?.currentContext;
    if (target != null) {
      Scrollable.ensureVisible(
        target,
        alignment: 0.5,
        duration: const Duration(milliseconds: 200),
      ).then((_) => _update());
    } else {
      _update();
    }
  }

  /// A few items at a time: most of the visible width.
  void _move(int direction) {
    if (!_scroll.hasClients) return;
    final p = _scroll.position;
    final to = (p.pixels + direction * p.viewportDimension * 0.7).clamp(
      p.minScrollExtent,
      p.maxScrollExtent,
    );
    _scroll.animateTo(
      to,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  /// The mouse wheel (vertical or horizontal) scrolls the strip.
  void _wheel(PointerSignalEvent e) {
    if (e is! PointerScrollEvent || !_scroll.hasClients) return;
    final p = _scroll.position;
    final delta = e.scrollDelta.dx != 0 ? e.scrollDelta.dx : e.scrollDelta.dy;
    _scroll.jumpTo(
      (p.pixels + delta).clamp(p.minScrollExtent, p.maxScrollExtent),
    );
  }

  Widget _arrow(String key, IconData icon, String? tip, VoidCallback? onTap) =>
      IconButton(
        key: Key('${widget.keyPrefix}-strip-$key'),
        tooltip: tip,
        visualDensity: VisualDensity.compact,
        color: AmaterasuColors.textPrimary,
        disabledColor: AmaterasuColors.textMuted.withValues(alpha: 0.4),
        icon: Icon(icon),
        onPressed: onTap,
      );

  /// Nono giro, blocco D: a fade on the side with more to scroll, so a
  /// pill at the edge reads as "more this way", not as cut.
  Widget _fade(Widget child) {
    if (!amaterasuBordiLancioEnabled || (!_canBack && !_canForward)) {
      return child;
    }
    return ShaderMask(
      key: Key('${widget.keyPrefix}-strip-fade'),
      blendMode: BlendMode.dstIn,
      shaderCallback: (r) {
        final edge = r.width <= 0 ? 0.0 : (28 / r.width).clamp(0.0, 0.3);
        return LinearGradient(
          colors: [
            _canBack ? Colors.transparent : AmaterasuColors.page,
            AmaterasuColors.page,
            AmaterasuColors.page,
            _canForward ? Colors.transparent : AmaterasuColors.page,
          ],
          stops: [0, edge, 1 - edge, 1],
        ).createShader(r);
      },
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) => SizedBox(
    height: widget.height,
    child: Row(
      children: [
        _arrow(
          'prev',
          Icons.chevron_left_rounded,
          widget.previousLabel,
          _canBack ? () => _move(-1) : null,
        ),
        Expanded(
          child: Listener(
            onPointerSignal: _wheel,
            child: ScrollConfiguration(
              // Drag with the finger, the mouse and the trackpad too.
              behavior: ScrollConfiguration.of(context).copyWith(
                dragDevices: {
                  PointerDeviceKind.touch,
                  PointerDeviceKind.mouse,
                  PointerDeviceKind.trackpad,
                  PointerDeviceKind.stylus,
                },
                scrollbars: false,
              ),
              child: NotificationListener<ScrollMetricsNotification>(
                onNotification: (_) {
                  _update();
                  return false;
                },
                child: _fade(
                  KeyedSubtree(
                    key: _viewKey,
                    child: SingleChildScrollView(
                      key: Key('${widget.keyPrefix}-strip'),
                      controller: _scroll,
                      scrollDirection: Axis.horizontal,
                      padding: widget.padding,
                      child: Row(
                        children: [
                          for (final (i, c) in widget.children.indexed)
                            KeyedSubtree(key: _keyOf(i), child: c),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        _arrow(
          'next',
          Icons.chevron_right_rounded,
          widget.nextLabel,
          _canForward ? () => _move(1) : null,
        ),
      ],
    ),
  );
}
