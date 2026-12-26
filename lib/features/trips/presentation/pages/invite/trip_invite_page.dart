// Pagina di un invito ricevuto (vecchio link /invite/): controlla il link e,
// dal giro 15 (2.1.4), chiede di entrare: poi "richiesta mandata".
// Con amaterasuAuthV2Enabled il contenuto è come la tavola (trip_invite_v2).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:go_router/go_router.dart';
import 'package:amaterasutrip/core/navigation/invite_auth_return.dart';
import 'package:amaterasutrip/core/web/amaterasu_app_ready.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/features/trips/data/repositories/trip_invite_repository.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'trip_invite_v2.dart';

class TripInvitePage extends ConsumerStatefulWidget {
  const TripInvitePage({super.key, required this.tripId, required this.token});

  final String tripId;
  final String token;

  @override
  ConsumerState<TripInvitePage> createState() => _TripInvitePageState();
}

class _TripInvitePageState extends ConsumerState<TripInvitePage> {
  late final Future<ValidatedTripInvite> _inviteFuture;

  /// True once the request to join is sent.
  bool _sent = false;

  @override
  void initState() {
    super.initState();
    // 2.1.1: pagina aperta senza account, il sole di caricamento va via.
    WidgetsBinding.instance.addPostFrameCallback((_) => amaterasuAppReady());

    _inviteFuture = ref
        .read(tripInviteRepositoryProvider)
        .validateTripInvite(tripId: widget.tripId, token: widget.token);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.tripInviteAppBarTitle)),
      body: SafeArea(
        child: FutureBuilder<ValidatedTripInvite>(
          future: _inviteFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: AmaterasuLoader());
            }

            if (snapshot.hasError) {
              return _InviteError(
                onRetry: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute<void>(
                      builder: (context) => TripInvitePage(
                        tripId: widget.tripId,
                        token: widget.token,
                      ),
                    ),
                  );
                },
              );
            }

            final invite = snapshot.data;

            if (_sent) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(AmaterasuSpacing.lg),
                  child: Text(
                    l10n.tripJoinRequestSent,
                    key: const Key('trip-invite-sent'),
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            }

            if (invite == null) {
              return const _InviteError();
            }

            final Widget Function({
              required ValidatedTripInvite invite,
              required VoidCallback onContinue,
            })
            content = amaterasuAuthV2Enabled
                ? TripInviteV2Content.new
                : _InviteContent.new;
            return content(
              invite: invite,
              onContinue: () async {
                final returnTo = Uri(
                  path: '/trip-invite/${widget.tripId}',
                  queryParameters: {'token': widget.token},
                ).toString();

                final user = FirebaseAuth.instance.currentUser;

                if (user == null) {
                  context.go(InviteAuthReturn.route('/', returnTo));
                  return;
                }

                if (!user.emailVerified) {
                  context.go(InviteAuthReturn.route('/verify-email', returnTo));
                  return;
                }

                try {
                  final outcome = await ref
                      .read(tripInviteRepositoryProvider)
                      .joinTripInvite(
                        tripId: widget.tripId,
                        token: widget.token,
                      );
                  if (!mounted) return;
                  if (outcome == TripJoinOutcome.requested) {
                    setState(() => _sent = true);
                    return;
                  }
                  this.context.go('/trips/${widget.tripId}');
                } on FirebaseFunctionsException catch (error) {
                  if (!mounted) return;
                  final message = switch (error.code) {
                    'already-exists' => 'Sei gia membro del viaggio.',
                    'permission-denied' => 'Invito non valido o revocato.',
                    'failed-precondition' => 'Verifica la tua email.',
                    _ => 'Impossibile confermare la partecipazione.',
                  };
                  showAmaterasuMessage(this.context, message);
                } catch (error) {
                  debugPrint('AMATERASU_JOIN_ERROR_TYPE: ${error.runtimeType}');
                  if (!mounted) return;
                  showAmaterasuMessage(
                    this.context,
                    'Impossibile confermare la partecipazione.',
                  );
                }
              },
            );
          },
        ),
      ),
    );
  }
}

class _InviteContent extends StatelessWidget {
  const _InviteContent({required this.invite, required this.onContinue});

  final ValidatedTripInvite invite;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final startDate = invite.startDate == null
        ? null
        : AmaterasuDates.day(context, invite.startDate!);

    final endDate = invite.endDate == null
        ? null
        : AmaterasuDates.day(context, invite.endDate!);

    final dateLabel = switch ((startDate, endDate)) {
      (final String start, final String end) => '$start - $end',
      (final String start, null) => start,
      (null, final String end) => end,
      _ => null,
    };

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AmaterasuSpacing.lg),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AmaterasuLayout.narrowMaxWidth,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                Icons.card_travel_rounded,
                size: 72,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(height: AmaterasuSpacing.lg),
              Text(
                l10n.tripInviteHeading,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AmaterasuSpacing.xl),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AmaterasuSpacing.legacy20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        invite.name,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: AmaterasuSpacing.sm2),
                      Row(
                        children: [
                          const Icon(
                            (amaterasuRoundedIconsEnabled
                                ? Icons.location_on_rounded
                                : Icons.location_on_outlined),
                          ),
                          const SizedBox(width: AmaterasuSpacing.sm),
                          Expanded(child: Text(invite.destination)),
                        ],
                      ),
                      if (dateLabel != null) ...[
                        const SizedBox(height: AmaterasuSpacing.sm2),
                        Row(
                          children: [
                            const Icon(
                              (amaterasuRoundedIconsEnabled
                                  ? Icons.calendar_month_rounded
                                  : Icons.calendar_month_outlined),
                            ),
                            const SizedBox(width: AmaterasuSpacing.sm),
                            Expanded(child: Text(dateLabel)),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AmaterasuSpacing.lg),
              FilledButton(
                onPressed: onContinue,
                child: Text(AppLocalizations.of(context)!.tripInviteJoin),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InviteError extends StatelessWidget {
  const _InviteError({this.onRetry});

  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AmaterasuSpacing.lg),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AmaterasuLayout.narrowMaxWidth,
          ),
          child: Column(
            children: [
              Icon(
                Icons.link_off_rounded,
                size: 72,
                color: theme.colorScheme.error,
              ),
              const SizedBox(height: AmaterasuSpacing.lg),
              Text(
                l10n.tripInviteUnavailableTitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AmaterasuSpacing.sm2),
              Text(l10n.tripInviteUnavailableBody, textAlign: TextAlign.center),
              if (onRetry != null) ...[
                const SizedBox(height: AmaterasuSpacing.lg),
                OutlinedButton(
                  onPressed: onRetry,
                  child: Text(l10n.tripInviteRetry),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
