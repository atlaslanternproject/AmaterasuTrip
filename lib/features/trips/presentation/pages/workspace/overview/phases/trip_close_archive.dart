// Giro 20 (punto 17): "Archivia il viaggio" di Chiudi il viaggio chiede
// conferma e archivia lì, con gli stessi testi e la stessa funzione di
// Gestione viaggio. Solo l'Organizzatore lo vede; spento l'interruttore,
// porta in Gestione come prima.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/providers/trip_can_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_management_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripCloseArchiveButton extends ConsumerStatefulWidget {
  const TripCloseArchiveButton({super.key, required this.trip});

  final Trip trip;

  @override
  ConsumerState<TripCloseArchiveButton> createState() => _State();
}

class _State extends ConsumerState<TripCloseArchiveButton> {
  bool _working = false;

  Future<void> _archive() async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await confirmAmaterasuAction(
      context,
      title: l10n.tripManagementFinalArchiveConfirmTitle,
      body: l10n.tripManagementFinalArchiveConfirmBody,
      confirmLabel: l10n.tripManagementFinalArchiveConfirmAction,
      icon: Icons.archive_rounded,
      keyPrefix: 'trip-close-archive-confirm',
    );
    if (!ok || !mounted) return;
    setState(() => _working = true);
    try {
      await ref
          .read(tripManagementRepositoryProvider)
          .setStatus(tripId: widget.trip.id, status: TripStatus.closed);
      if (mounted) {
        showAmaterasuMessage(context, l10n.tripManagementFinalStatusUpdated);
      }
    } catch (_) {
      if (mounted) {
        showAmaterasuMessage(context, l10n.tripManagementOperationError);
      }
    } finally {
      if (mounted) setState(() => _working = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final trip = widget.trip;
    if (!amaterasuPulsantiVeriEnabled) {
      return AmaterasuButton.primary(
        key: const Key('trip-close-archive'),
        label: l10n.tripCloseArchive,
        onPressed: () => context.go('/trips/${trip.id}/settings/management'),
      );
    }
    if (trip.status != TripStatus.active ||
        !ref.watch(tripCanProvider((trip.id, TripAction.closeDeleteTrip)))) {
      return const SizedBox.shrink();
    }
    return AmaterasuButton.primary(
      key: const Key('trip-close-archive'),
      label: l10n.tripCloseArchive,
      onPressed: _working ? null : _archive,
    );
  }
}
