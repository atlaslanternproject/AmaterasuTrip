// Pagina segnaposto comune per le sezioni del workspace non ancora sviluppate.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';

class TripPlaceholderPage extends StatelessWidget {
  const TripPlaceholderPage({
    super.key,
    required this.title,
    required this.icon,
    required this.tripId,
    this.bottomNavigationBar,
    this.onBack,
  });

  final String title;
  final IconData icon;
  final String tripId;
  final Widget? bottomNavigationBar;
  final VoidCallback? onBack;

  static const Color _backgroundColor = AmaterasuColors.surfaceDeep;
  static const Color _surfaceColor = AmaterasuColors.surfaceWarm;
  static const Color _borderColor = AmaterasuColors.borderAccent;
  static const Color _accentColor = AmaterasuColors.accentBudget;
  static const Color _titleColor = AmaterasuColors.textPrimary;
  static const Color _secondaryTextColor = AmaterasuColors.textSecondary;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      bottomNavigationBar: bottomNavigationBar,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AmaterasuSpacing.sm2,
                AmaterasuSpacing.sm2,
                AmaterasuSpacing.legacy20,
                AmaterasuSpacing.sm2,
              ),
              child: Row(
                children: [
                  IconButton(
                    tooltip: MaterialLocalizations.of(
                      context,
                    ).backButtonTooltip,
                    onPressed: onBack ?? () => Navigator.of(context).maybePop(),
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: _titleColor,
                    ),
                  ),
                  const SizedBox(width: AmaterasuSpacing.xs),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        color: _titleColor,
                        fontSize: AmaterasuTextSize.display,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(AmaterasuSpacing.lg),
                  child: Container(
                    width: double.infinity,
                    constraints: const BoxConstraints(
                      maxWidth: AmaterasuLayout.narrowMaxWidth,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: AmaterasuSpacing.lg,
                      vertical: AmaterasuSpacing.legacy36,
                    ),
                    decoration: BoxDecoration(
                      color: _surfaceColor,
                      borderRadius: BorderRadius.circular(
                        AmaterasuRadius.legacy22,
                      ),
                      border: Border.all(
                        color: _borderColor.withValues(alpha: 0.7),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 68,
                          height: 68,
                          decoration: BoxDecoration(
                            color: _accentColor.withValues(alpha: 0.12),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: _accentColor.withValues(alpha: 0.5),
                            ),
                          ),
                          child: Icon(icon, color: _accentColor, size: 32),
                        ),
                        const SizedBox(height: AmaterasuSpacing.legacy20),
                        Text(
                          title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: _titleColor,
                            fontSize: AmaterasuTextSize.number,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: AmaterasuSpacing.sm),
                        Text(
                          tripId,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: _secondaryTextColor,
                            fontSize: AmaterasuTextSize.label,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
