// Riga dei viaggiatori nella testata della Home del viaggio (tavola
// TripHome, amaterasuPhasesV2Enabled): solo gli username, nell'ordine dei
// membri, dalla lettura dei membri già usata dalle sezioni.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/format/amaterasu_format.dart';

class TripHomeTravellersLine extends ConsumerWidget {
  const TripHomeTravellersLine({super.key, required this.tripId});

  final String tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final names = ref.watch(tripStaysMemberNamesProvider(tripId)).values;
    if (names.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: AmaterasuSpacing.sm),
      child: Row(
        key: const Key('trip-home-travellers'),
        children: [
          const Icon(
            Icons.group_rounded,
            color: AmaterasuColors.accentBudget,
            size: 18,
          ),
          const SizedBox(width: AmaterasuSpacing.xs),
          Expanded(
            child: Text(
              (amaterasuFormattatoriEnabled
                      ? amaterasuNomiViaggiatori(names)
                      : names)
                  .join(', '),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AmaterasuColors.textSecondary,
                fontSize: AmaterasuTextSize.body,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
