// Una riga della prontezza della Home del viaggio (spostata dai riquadri
// della fase Prima nel settimo giro): spunta o croce, testo e, con
// amaterasuPiccoliEnabled, la freccia per sistemare quello che manca (M21).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class TripHomeReadyRow extends StatelessWidget {
  const TripHomeReadyRow({
    super.key,
    required this.rowKey,
    required this.ok,
    required this.text,
    required this.onTap,
  });

  /// Last part of the key `trip-home-ready-<rowKey>`.
  final String rowKey;
  final bool ok;
  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    key: Key('trip-home-ready-$rowKey'),
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: AmaterasuSpacing.xs),
      child: Row(
        children: [
          Icon(
            ok ? Icons.check_circle_rounded : Icons.cancel_rounded,
            size: 18,
            color: ok ? AmaterasuColors.success : AmaterasuColors.error,
          ),
          const SizedBox(width: AmaterasuSpacing.sm),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: AmaterasuColors.textPrimary),
            ),
          ),
          if (amaterasuPiccoliEnabled && !ok)
            const Icon(
              Icons.chevron_right_rounded,
              color: AmaterasuColors.accentBudget,
            ),
        ],
      ),
    ),
  );
}
