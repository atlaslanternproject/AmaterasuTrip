// Blocco "Link di invito" della pagina "Inviti e link" (giro 11, J; giro 15,
// 2.1.4): la frase "Chi apre il link chiede di entrare..." e il componente
// unico dell'invito. Le richieste di entrare stanno in cima a Viaggiatori.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/invite/trip_invite_actions.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripReadableInviteBlock extends ConsumerWidget {
  const TripReadableInviteBlock({super.key, required this.tripId});

  final String tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final name = ref.watch(tripProvider(tripId)).asData?.value?.name ?? '';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.readableLinksInviteHint,
          style: const TextStyle(color: AmaterasuColors.textSecondary),
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        TripInviteActions(tripId: tripId, tripName: name),
      ],
    );
  }
}
