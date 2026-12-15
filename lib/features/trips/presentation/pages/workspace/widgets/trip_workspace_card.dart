// Card del workspace del viaggio (oggi non usata da nessuna pagina).

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';

// TODO(audit): C1 widget non usato da nessuna pagina: decidere se eliminarlo o usarlo.
class TripWorkspaceCard extends StatelessWidget {
  const TripWorkspaceCard({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final IconData icon;
  final VoidCallback onTap;

  static const Color _surfaceColor = AmaterasuColors.surfaceWarm;
  static const Color _borderColor = AmaterasuColors.borderAccent;
  static const Color _accentColor = AmaterasuColors.accentBudget;
  static const Color _titleColor = AmaterasuColors.textPrimary;
  static const Color _secondaryTextColor = AmaterasuColors.textSecondary;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _surfaceColor,
      borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AmaterasuSpacing.md),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
            border: Border.all(color: _borderColor.withValues(alpha: 0.6)),
          ),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: _accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AmaterasuRadius.md),
                ),
                child: Icon(icon, color: _accentColor, size: 24),
              ),
              const SizedBox(width: AmaterasuSpacing.legacy14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: _titleColor,
                        fontSize: AmaterasuTextSize.legacy16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (subtitle != null && subtitle!.isNotEmpty) ...[
                      const SizedBox(height: AmaterasuSpacing.legacy3),
                      Text(
                        subtitle!,
                        style: const TextStyle(
                          color: _secondaryTextColor,
                          fontSize: AmaterasuTextSize.bodySmall,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: AmaterasuSpacing.legacy10),
              const Icon(
                Icons.chevron_right_rounded,
                color: _secondaryTextColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
