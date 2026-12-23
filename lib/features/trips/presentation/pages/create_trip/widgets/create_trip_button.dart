// Bottone per creare il viaggio.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_tones.dart';

class CreateTripButton extends StatelessWidget {
  const CreateTripButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isEnabled = true,
  });

  final String label;
  final VoidCallback onPressed;
  final bool isEnabled;

  static const Color _creamColor = AmaterasuLegacyTones.cFFFFF4E6;

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 180),
      opacity: isEnabled ? 1 : 0.45,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isEnabled ? onPressed : null,
          borderRadius: BorderRadius.circular(AmaterasuRadius.legacy17),
          child: Ink(
            height: 58,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AmaterasuRadius.legacy17),
              gradient: const LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  AmaterasuLegacyTones.cFFB93622,
                  AmaterasuColors.accentVermilion,
                  AmaterasuLegacyTones.cFFF08A38,
                ],
              ),
              boxShadow: isEnabled
                  ? [
                      BoxShadow(
                        color: AmaterasuColors.accentVermilion.withValues(
                          alpha: 0.22,
                        ),
                        blurRadius: 18,
                        offset: const Offset(0, 7),
                      ),
                    ]
                  : null,
            ),
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      color: _creamColor,
                      fontSize: AmaterasuTextSize.body,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.9,
                    ),
                  ),
                  const SizedBox(width: AmaterasuSpacing.legacy10),
                  const Icon(
                    Icons.arrow_forward_rounded,
                    color: _creamColor,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
