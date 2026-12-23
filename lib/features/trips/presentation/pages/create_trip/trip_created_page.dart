// Pagina di conferma dopo la creazione del viaggio, con invito e apertura.
// Con amaterasuNewTripStepsEnabled è come la tavola (trip_created_v2.dart).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_hikari_note.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import 'package:amaterasutrip/features/trips/data/repositories/trip_invite_repository.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_tones.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_surfaces.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_veils.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:go_router/go_router.dart';
import 'package:amaterasutrip/features/trips/tools/paste/trip_paste_confirmation_flow.dart';

part 'trip_created_v2.dart';

class TripCreatedPage extends ConsumerStatefulWidget {
  const TripCreatedPage({
    super.key,
    required this.tripId,
    required this.tripName,
    required this.onEnterTrip,
    this.startDate,
  });

  final String tripId;
  final String tripName;
  final VoidCallback onEnterTrip;

  /// Partenza, per i giorni mancanti della pagina come la tavola.
  final DateTime? startDate;

  static const Color _surfaceColor = AmaterasuColors.surfaceNeutral;
  static const Color _borderColor = AmaterasuColors.surfaceHigh;
  static const Color _creamColor = AmaterasuColors.textPrimary;
  static const Color _accentColor = AmaterasuColors.accentVermilion;

  @override
  ConsumerState<TripCreatedPage> createState() => _TripCreatedPageState();
}

class _TripCreatedPageState extends ConsumerState<TripCreatedPage> {
  static const Color _backgroundColor = AmaterasuColors.page;
  static const Color _creamColor = AmaterasuColors.textPrimary;
  static const Color _secondaryTextColor = AmaterasuColors.textSecondary;

  TripInviteCredentials? _activeInvite;
  Future<TripInviteCredentials>? _inviteRequest;

  Future<TripInviteCredentials> _ensureInvite() async {
    final cached = _activeInvite;

    if (cached != null) {
      return cached;
    }

    final pending = _inviteRequest;

    if (pending != null) {
      return pending;
    }

    final request = ref
        .read(tripInviteRepositoryProvider)
        .createTripInvite(tripId: widget.tripId);

    _inviteRequest = request;

    try {
      final invite = await request;
      _activeInvite = invite;
      return invite;
    } finally {
      if (identical(_inviteRequest, request)) {
        _inviteRequest = null;
      }
    }
  }

  String _buildInvitationUrl(TripInviteCredentials invite) {
    final encodedTripId = Uri.encodeComponent(invite.tripId);
    final encodedToken = Uri.encodeQueryComponent(invite.token);

    return 'https://amaterasutrip.web.app/invite/'
        '$encodedTripId?token=$encodedToken';
  }

  Future<String> _ensureInvitationUrl() async {
    final invite = await _ensureInvite();
    return _buildInvitationUrl(invite);
  }

  Future<void> _copyInvitation() async {
    final l10n = AppLocalizations.of(context)!;

    try {
      final url = await _ensureInvitationUrl();

      await Clipboard.setData(ClipboardData(text: url));

      if (!mounted) {
        return;
      }

      showAmaterasuMessage(context, l10n.tripCreatedLinkCopied, replace: true);
    } catch (_) {
      _showInviteError();
    }
  }

  Future<void> _shareInvitation() async {
    final l10n = AppLocalizations.of(context)!;

    try {
      final url = await _ensureInvitationUrl();

      if (!mounted) {
        return;
      }

      if (kIsWeb) {
        await Clipboard.setData(ClipboardData(text: url));
        if (!mounted) return;

        showAmaterasuMessage(
          context,
          l10n.tripCreatedLinkCopied,
          replace: true,
        );
        return;
      }

      await SharePlus.instance.share(
        ShareParams(
          subject: l10n.tripCreatedInviteShareSubject(widget.tripName),
          text: l10n.tripCreatedInviteShareText(widget.tripName, url),
        ),
      );
    } catch (_) {
      _showInviteError();
    }
  }

  void _showInviteError() {
    if (!mounted) {
      return;
    }

    final l10n = AppLocalizations.of(context)!;

    showAmaterasuMessage(context, l10n.tripCreatedInviteError, replace: true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (amaterasuNewTripStepsEnabled) return _v2(l10n);

    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AmaterasuSpacing.legacy22,
            AmaterasuSpacing.legacy34,
            AmaterasuSpacing.legacy22,
            AmaterasuSpacing.xl,
          ),
          child: Column(
            children: [
              const _SuccessHero(),
              const SizedBox(height: AmaterasuSpacing.legacy30),

              Text(
                l10n.tripCreatedTitle(widget.tripName),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: _creamColor,
                  fontSize: AmaterasuTextSize.legacy28,
                  height: 1.15,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AmaterasuSpacing.sm2),

              Text(
                l10n.tripCreatedSubtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: _secondaryTextColor,
                  fontSize: AmaterasuTextSize.body,
                  height: 1.55,
                ),
              ),
              const SizedBox(height: AmaterasuSpacing.legacy30),

              _PrimaryButton(
                label: l10n.tripCreatedInviteTravellers,
                icon: (amaterasuRoundedIconsEnabled
                    ? Icons.group_add_rounded
                    : Icons.group_add_outlined),
                onTap: _shareInvitation,
              ),
              const SizedBox(height: AmaterasuSpacing.sm2),

              Row(
                children: [
                  Expanded(
                    child: _SecondaryButton(
                      label: l10n.tripCreatedCopyLink,
                      icon: Icons.link_rounded,
                      onTap: _copyInvitation,
                    ),
                  ),
                  const SizedBox(width: AmaterasuSpacing.sm2),
                  Expanded(
                    child: _SecondaryButton(
                      label: l10n.tripCreatedShare,
                      icon: Icons.ios_share_rounded,
                      onTap: _shareInvitation,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AmaterasuSpacing.sm2),

              _SecondaryButton(
                label: l10n.tripCreatedEnterTrip,
                icon: Icons.arrow_forward_rounded,
                onTap: widget.onEnterTrip,
              ),
              const SizedBox(height: AmaterasuSpacing.legacy30),

              const _BottomDecoration(),
            ],
          ),
        ),
      ),
    );
  }
}

class _SuccessHero extends StatelessWidget {
  const _SuccessHero();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 190,
        height: 190,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: TripCreatedPage._accentColor.withValues(alpha: 0.45),
          ),
          boxShadow: [
            BoxShadow(
              color: TripCreatedPage._accentColor.withValues(alpha: 0.18),
              blurRadius: 38,
              spreadRadius: 4,
            ),
          ],
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AmaterasuLegacyTones.cFF7A2E1D,
              AmaterasuLegacySurfaces.cFF351711,
              AmaterasuLegacySurfaces.cFF160D0A,
            ],
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            const Positioned(
              top: 35,
              child: Icon(
                (amaterasuRoundedIconsEnabled
                    ? Icons.wb_sunny_rounded
                    : Icons.wb_sunny_outlined),
                color: AmaterasuLegacyVeils.c55F4A261,
                size: 76,
              ),
            ),
            const Positioned(
              bottom: 31,
              child: Icon(
                amaterasuCopertinaNeutraEnabled
                    ? Icons.luggage_rounded
                    : Icons.temple_buddhist_rounded,
                color: TripCreatedPage._creamColor,
                size: 92,
              ),
            ),
            Positioned(
              right: 25,
              top: 30,
              child: Transform.rotate(
                angle: 0.45,
                child: const Icon(
                  (amaterasuRoundedIconsEnabled
                      ? Icons.local_florist_rounded
                      : Icons.local_florist_outlined),
                  color: AmaterasuLegacyVeils.c99F2B5A7,
                  size: 22,
                ),
              ),
            ),
            Positioned(
              left: 24,
              top: 65,
              child: Transform.rotate(
                angle: -0.4,
                child: const Icon(
                  (amaterasuRoundedIconsEnabled
                      ? Icons.local_florist_rounded
                      : Icons.local_florist_outlined),
                  color: AmaterasuLegacyVeils.c77F2B5A7,
                  size: 17,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AmaterasuRadius.legacy17),
        child: Ink(
          width: double.infinity,
          height: 58,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AmaterasuRadius.legacy17),
            gradient: const LinearGradient(
              colors: [
                AmaterasuLegacyTones.cFFB93622,
                AmaterasuColors.accentVermilion,
                AmaterasuLegacyTones.cFFF08A38,
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: TripCreatedPage._accentColor.withValues(alpha: 0.22),
                blurRadius: 18,
                offset: const Offset(0, 7),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: TripCreatedPage._creamColor, size: 21),
              const SizedBox(width: AmaterasuSpacing.legacy10),
              Text(
                label,
                style: const TextStyle(
                  color: TripCreatedPage._creamColor,
                  fontSize: AmaterasuTextSize.body,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SecondaryButton extends StatelessWidget {
  const _SecondaryButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AmaterasuRadius.legacy17),
        child: Ink(
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            color: TripCreatedPage._surfaceColor,
            borderRadius: BorderRadius.circular(AmaterasuRadius.legacy17),
            border: Border.all(color: TripCreatedPage._borderColor),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: TripCreatedPage._creamColor, size: 20),
              const SizedBox(width: AmaterasuSpacing.legacy9),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: TripCreatedPage._creamColor,
                    fontSize: AmaterasuTextSize.bodySmall,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomDecoration extends StatelessWidget {
  const _BottomDecoration();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AmaterasuRadius.lg2),
        border: Border.all(color: TripCreatedPage._borderColor),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AmaterasuLegacySurfaces.cFF2A1711,
            AmaterasuLegacySurfaces.cFF18100D,
            AmaterasuColors.surfaceDeep,
          ],
        ),
      ),
      child: const Stack(
        children: [
          Positioned(
            left: 20,
            bottom: 10,
            child: Icon(
              (amaterasuRoundedIconsEnabled
                  ? Icons.landscape_rounded
                  : Icons.landscape_outlined),
              color: AmaterasuLegacyVeils.c33F2E7D5,
              size: 70,
            ),
          ),
          Positioned(
            right: 22,
            bottom: 12,
            child: Icon(
              Icons.flight_takeoff_rounded,
              color: AmaterasuLegacyVeils.c55E35B28,
              size: 34,
            ),
          ),
        ],
      ),
    );
  }
}
