// Riquadro comune della Home del viaggio per fase: icona con il colore di
// accento, titolo e contenuto, nello stile delle card del workspace. Ogni
// riquadro della dashboard (conto alla rovescia, prontezza, oggi...) lo usa.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class TripHomeTile extends StatelessWidget {
  const TripHomeTile({
    super.key,
    required this.icon,
    required this.title,
    required this.children,
    this.onTap,
    this.trailing,
  });

  /// Short value on the right of the title ("3 di 5").
  final String? trailing;

  final IconData icon;
  final String title;
  final List<Widget> children;

  /// Opens the related section, when there is one.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm2),
    child: Material(
      color: AmaterasuColors.surfaceWarm,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
        side: const BorderSide(color: AmaterasuColors.borderWarm),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AmaterasuSpacing.legacy14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, size: 20, color: AmaterasuColors.accentBudget),
                  const SizedBox(width: AmaterasuSpacing.legacy10),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        color: AmaterasuColors.textPrimary,
                        fontSize: AmaterasuTextSize.legacy16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  if (trailing case final value?)
                    Text(
                      value,
                      style: const TextStyle(
                        color: AmaterasuColors.accentAmber,
                        fontSize: AmaterasuTextSize.bodySmall,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  if (onTap != null)
                    const Icon(
                      Icons.chevron_right_rounded,
                      color: AmaterasuColors.textMuted,
                    ),
                ],
              ),
              const SizedBox(height: AmaterasuSpacing.sm),
              ...children,
            ],
          ),
        ),
      ),
    ),
  );
}
