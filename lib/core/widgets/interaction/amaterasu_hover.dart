// Solo computer (passo 5g): al passaggio del mouse il bordo della card o del
// pulsante diventa arancio e il cursore è la mano. Con [enabled] spento
// (amaterasuDesktopPointerEnabled) restituisce il figlio così com'è.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_motion.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';

class AmaterasuHover extends StatefulWidget {
  const AmaterasuHover({
    super.key,
    required this.child,
    this.radius = AmaterasuRadius.md2,
    this.enabled = amaterasuDesktopPointerEnabled,
  });

  final Widget child;
  final double radius;
  final bool enabled;

  @override
  State<AmaterasuHover> createState() => _AmaterasuHoverState();
}

class _AmaterasuHoverState extends State<AmaterasuHover> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) return widget.child;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: AmaterasuMotion.fast,
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(widget.radius),
          border: Border.all(
            color: _hover ? AmaterasuColors.accentBudget : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: widget.child,
      ),
    );
  }
}
