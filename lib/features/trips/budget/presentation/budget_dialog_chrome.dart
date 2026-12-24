// Stile comune dei dialoghi del budget (sfondo, bordi, titoli).

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';

/// Visual conventions shared by Budget dialogs.
///
/// Presentation only: no financial state or Firebase calls.
abstract final class BudgetDialogChrome {
  static const background = AmaterasuColors.surfaceCard;
  static const surface = Color(0xFF2C211C);
  static const border = AmaterasuColors.borderStrong;
  static const cream = AmaterasuColors.textPrimary;
  static const muted = AmaterasuColors.textSecondary;
  static const gold = AmaterasuColors.accentGold;
  static const orange = AmaterasuColors.accentOrange;

  static const shape = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(20)),
    side: BorderSide(color: border),
  );

  static const insetPadding = EdgeInsets.symmetric(
    horizontal: AmaterasuSpacing.md,
    vertical: AmaterasuSpacing.legacy20,
  );

  static const titlePadding = EdgeInsets.fromLTRB(
    AmaterasuSpacing.legacy22,
    AmaterasuSpacing.legacy20,
    AmaterasuSpacing.legacy22,
    AmaterasuSpacing.legacy10,
  );
  static const contentPadding = EdgeInsets.fromLTRB(
    AmaterasuSpacing.legacy22,
    AmaterasuSpacing.sm,
    AmaterasuSpacing.legacy22,
    AmaterasuSpacing.sm2,
  );
  static const actionsPadding = EdgeInsets.fromLTRB(
    AmaterasuSpacing.legacy18,
    AmaterasuSpacing.xs,
    AmaterasuSpacing.legacy18,
    AmaterasuSpacing.md,
  );

  static Widget header({
    required String title,
    String? subtitle,
    required IconData icon,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: border),
          ),
          child: Icon(icon, size: 21, color: gold),
        ),
        const SizedBox(width: AmaterasuSpacing.sm2),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: cream,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: AmaterasuSpacing.legacy3),
                Text(
                  subtitle,
                  style: const TextStyle(color: muted, fontSize: 12),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  static Widget section({
    required String title,
    required IconData icon,
    required List<Widget> children,
    bool initiallyExpanded = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(top: AmaterasuSpacing.legacy10),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(AmaterasuRadius.md),
        border: Border.all(color: border),
      ),
      clipBehavior: Clip.antiAlias,
      // Giro 14: il tema dell'app (non quello di serie di Flutter, viola),
      // così anche i popup aperti da qui hanno i colori dell'app.
      child: Builder(
        builder: (context) => Theme(
          data: Theme.of(context).copyWith(
            dividerColor: Colors.transparent,
            splashColor: orange.withValues(alpha: 0.10),
          ),
          child: Material(
            color: Colors.transparent,
            child: ExpansionTile(
              initiallyExpanded: initiallyExpanded,
              iconColor: gold,
              collapsedIconColor: muted,
              tilePadding: const EdgeInsets.symmetric(
                horizontal: AmaterasuSpacing.legacy14,
                vertical: AmaterasuSpacing.legacy2,
              ),
              childrenPadding: const EdgeInsets.fromLTRB(
                AmaterasuSpacing.legacy14,
                0,
                AmaterasuSpacing.legacy14,
                AmaterasuSpacing.md,
              ),
              leading: Icon(icon, size: 19, color: gold),
              title: Text(
                title,
                style: const TextStyle(
                  color: cream,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: children,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
