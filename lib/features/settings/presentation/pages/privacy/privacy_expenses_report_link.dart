// Esporta dati > Report spese (terzo giro, blocco D): niente CSV nuovo; per
// ogni viaggio un link che apre Esporta del viaggio, dove c'è già il
// Report spese. I viaggi sono quelli già letti dalla Home (nessuna lettura
// in più per viaggio).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class PrivacyExpensesReportLink extends ConsumerWidget {
  const PrivacyExpensesReportLink({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final trips = ref.watch(userTripsProvider).asData?.value ?? const [];
    if (trips.isEmpty) return const SizedBox.shrink();
    return Column(
      key: const Key('privacy-expenses-report'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AmaterasuSpacing.md),
        Text(
          l10n.privacyExpensesReportBody,
          style: const TextStyle(color: AmaterasuColors.textSecondary),
        ),
        for (final trip in trips)
          TextButton.icon(
            key: Key('privacy-expenses-report-${trip.id}'),
            icon: const Icon(Icons.receipt_long_rounded),
            label: Text(l10n.privacyExpensesReportOpen(trip.name)),
            onPressed: () => context.push('/trips/${trip.id}/more/export'),
          ),
      ],
    );
  }
}
