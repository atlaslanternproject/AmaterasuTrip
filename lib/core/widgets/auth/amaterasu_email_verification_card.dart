// Card riutilizzabile che invita a verificare l'email
// e permette di reinviare il messaggio di verifica.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_surfaces.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';

class AmaterasuEmailVerificationCard extends StatelessWidget {
  final String title;
  final String description;
  final String confirmedText;
  final String resendText;
  final String? message;
  final VoidCallback onConfirmed;
  final VoidCallback onResend;
  final bool compact;

  const AmaterasuEmailVerificationCard({
    super.key,
    required this.title,
    required this.description,
    required this.confirmedText,
    required this.resendText,
    required this.onConfirmed,
    required this.onResend,
    this.message,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(
        compact ? AmaterasuSpacing.md : AmaterasuSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: AmaterasuLegacySurfaces.cFF1C1E26,
        borderRadius: BorderRadius.circular(AmaterasuRadius.lg2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            (amaterasuRoundedIconsEnabled
                ? Icons.mark_email_read_rounded
                : Icons.mark_email_read_outlined),
            color: Colors.amber,
            size: compact ? 48 : 72,
          ),
          SizedBox(height: compact ? 14 : 24),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AmaterasuColors.white,
              fontSize: compact ? 20 : 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: compact ? 12 : 18),
          Text(
            description,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white70,
              fontSize: compact ? 14 : 16,
              height: compact ? 1.35 : 1.5,
            ),
          ),
          SizedBox(height: compact ? 14 : 20),
          if (message != null) ...[
            Container(
              padding: const EdgeInsets.all(AmaterasuSpacing.sm2),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
                border: Border.all(
                  color: Colors.redAccent.withValues(alpha: 0.40),
                ),
              ),
              child: Text(
                message!,
                style: const TextStyle(color: AmaterasuColors.white),
              ),
            ),
            const SizedBox(height: AmaterasuSpacing.md),
          ],
          AmaterasuButton.large(label: confirmedText, onPressed: onConfirmed),
          SizedBox(height: compact ? 8 : 12),
          TextButton(onPressed: onResend, child: Text(resendText)),
        ],
      ),
    );
  }
}
