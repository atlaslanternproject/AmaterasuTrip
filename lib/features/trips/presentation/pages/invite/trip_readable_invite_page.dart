// Pagina dell'invito leggibile /invito/giappone-2027-volpe-blu (giro 11, J,
// 2.1.0): chi la apre accede (se serve) e chiede di entrare; l'Organizzatore
// approva dalla pagina "Link leggibili". I vecchi /invite/... non cambiano.

import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/navigation/invite_auth_return.dart';
import 'package:amaterasutrip/core/web/amaterasu_app_ready.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_page_frame.dart';
import 'package:amaterasutrip/features/trips/providers/trip_readable_links_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// Signed-in user: null, or whether the email is verified.
typedef ReadableInviteUser = bool? Function();

bool? _firebaseUser() {
  return FirebaseAuth.instance.currentUser?.emailVerified;
}

class TripReadableInvitePage extends ConsumerStatefulWidget {
  const TripReadableInvitePage({
    super.key,
    required this.slug,
    this.user = _firebaseUser,
  });

  final String slug;
  final ReadableInviteUser user;

  @override
  ConsumerState<TripReadableInvitePage> createState() => _State();
}

class _State extends ConsumerState<TripReadableInvitePage> {
  bool _busy = false;
  String? _message;

  @override
  void initState() {
    super.initState();
    // 2.1.1: pagina aperta senza account, il sole di caricamento va via.
    WidgetsBinding.instance.addPostFrameCallback((_) => amaterasuAppReady());
  }

  Future<void> _ask() async {
    final l10n = AppLocalizations.of(context)!;
    final returnTo = '/invito/${widget.slug}';
    final verified = widget.user();
    if (verified == null) {
      return context.go(InviteAuthReturn.route('/', returnTo));
    }
    if (!verified) {
      return context.go(InviteAuthReturn.route('/verify-email', returnTo));
    }
    setState(() => _busy = true);
    String message;
    try {
      final name = await ref
          .read(tripReadableLinksRepositoryProvider)
          .requestJoin(widget.slug);
      message = l10n.readableInviteSent(name);
    } on FirebaseFunctionsException catch (e) {
      message = switch (e.code) {
        'not-found' => l10n.readableInviteNotFound,
        'already-exists' => l10n.readableInviteAlready,
        'resource-exhausted' => l10n.readableInviteTooMany,
        _ => l10n.readableLinksError,
      };
    } catch (_) {
      message = l10n.readableLinksError;
    }
    if (mounted) {
      setState(() {
        _busy = false;
        _message = message;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final signedIn = widget.user() != null;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.readableInviteTitle)),
      body: AmaterasuPageFrame(
        kind: AmaterasuPageKind.list,
        child: ListView(
          padding: const EdgeInsets.all(AmaterasuSpacing.md),
          children: [
            Text(
              l10n.readableInviteBody,
              style: const TextStyle(color: AmaterasuColors.textSecondary),
            ),
            const SizedBox(height: AmaterasuSpacing.md),
            if (_message case final m?)
              Text(
                m,
                key: const Key('readable-invite-message'),
                style: const TextStyle(color: AmaterasuColors.textPrimary),
              )
            else
              AmaterasuButton.primary(
                key: const Key('readable-invite-ask'),
                icon: Icons.group_add_rounded,
                label: signedIn
                    ? l10n.readableInviteAsk
                    : l10n.readableInviteLogin,
                onPressed: _busy ? null : _ask,
              ),
          ],
        ),
      ),
    );
  }
}
