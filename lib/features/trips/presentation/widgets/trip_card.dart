// Card di un viaggio nell'elenco: copertina, nome, date e stato.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_surfaces.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_tones.dart';

enum TripCardStatus { inProgress, upcoming, completed }

class TripCard extends StatelessWidget {
  const TripCard({
    super.key,
    required this.status,
    required this.coverUrl,
    required this.statusLabel,
    required this.title,
    required this.date,
    required this.destination,
    required this.footer,
    required this.progress,
    required this.onTap,
  });

  final TripCardStatus status;
  final String? coverUrl;
  final String statusLabel;
  final String title;
  final String date;
  final String destination;
  final String footer;
  final double progress;
  final VoidCallback onTap;

  static const Color _surfaceColor = AmaterasuLegacySurfaces.cFF17100D;
  static const Color _borderColor = AmaterasuLegacyTones.cFF5B3023;
  static const Color _accentColor = AmaterasuColors.accentOrangeSoft;
  static const Color _titleColor = AmaterasuLegacyTones.cFFF5EBDD;
  static const Color _secondaryTextColor = AmaterasuLegacyTones.cFFC2B2A4;

  Color get _statusColor {
    switch (status) {
      case TripCardStatus.inProgress:
        return _accentColor;
      case TripCardStatus.upcoming:
        return AmaterasuLegacyTones.cFFD7A05C;
      case TripCardStatus.completed:
        return AmaterasuLegacyTones.cFFB5A79B;
    }
  }

  bool get _isCompleted => status == TripCardStatus.completed;

  bool get _hasCover => coverUrl != null && coverUrl!.trim().isNotEmpty;

  static double _textGrowth(BuildContext context) =>
      (MediaQuery.textScalerOf(context).scale(100) / 100 - 1).clamp(0.0, 1.0);

  @override
  Widget build(BuildContext context) {
    // Read as a button by screen readers (step 4a).
    return Semantics(
      button: true,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AmaterasuRadius.lg2),
          child: Ink(
            // 250 as always; taller only with enlarged text (130%, 200%).
            height: 250 + 60 * _textGrowth(context),
            decoration: BoxDecoration(
              color: _surfaceColor,
              borderRadius: BorderRadius.circular(AmaterasuRadius.lg2),
              border: Border.all(
                color: status == TripCardStatus.inProgress
                    ? _accentColor.withValues(alpha: 0.72)
                    : _borderColor.withValues(
                        alpha: _isCompleted ? 0.48 : 0.72,
                      ),
                width: status == TripCardStatus.inProgress ? 1.25 : 1,
              ),
              boxShadow: status == TripCardStatus.inProgress
                  ? [
                      BoxShadow(
                        color: _accentColor.withValues(alpha: 0.09),
                        blurRadius: 24,
                        spreadRadius: 1,
                      ),
                    ]
                  : null,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AmaterasuRadius.legacy19),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _buildBackground(),
                  _buildImageTreatment(),
                  _buildContent(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackground() {
    if (!_hasCover) {
      return const _TripCoverFallback();
    }

    return Image.network(
      coverUrl!,
      fit: BoxFit.cover,
      filterQuality: FilterQuality.high,
      errorBuilder: (context, error, stackTrace) {
        return const _TripCoverFallback();
      },
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) {
          return child;
        }

        return const _TripCoverFallback();
      },
    );
  }

  Widget _buildImageTreatment() {
    return Stack(
      fit: StackFit.expand,
      children: [
        if (_isCompleted)
          Container(color: AmaterasuColors.surfaceDeep.withValues(alpha: 0.26)),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: const [0, 0.32, 0.68, 1],
              colors: [
                Colors.black.withValues(alpha: 0.20),
                Colors.black.withValues(alpha: 0.08),
                AmaterasuLegacySurfaces.cFF100907.withValues(alpha: 0.58),
                AmaterasuLegacySurfaces.cFF090605.withValues(alpha: 0.94),
              ],
            ),
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                Colors.black.withValues(alpha: 0.18),
                Colors.transparent,
                Colors.black.withValues(alpha: 0.12),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContent() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.legacy18,
        AmaterasuSpacing.md,
        AmaterasuSpacing.md,
        AmaterasuSpacing.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: _StatusChip(
                    label: statusLabel,
                    color: _statusColor,
                    muted: _isCompleted,
                  ),
                ),
              ),
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.34),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AmaterasuColors.white.withValues(alpha: 0.14),
                  ),
                ),
                child: Icon(
                  Icons.chevron_right_rounded,
                  size: 25,
                  color: _titleColor.withValues(
                    alpha: _isCompleted ? 0.72 : 0.96,
                  ),
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: _titleColor.withValues(alpha: _isCompleted ? 0.84 : 1),
              fontSize: AmaterasuTextSize.legacy25,
              fontFamily: AmaterasuFonts.title,
              height: 1.04,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.65,
              shadows: const [Shadow(color: Colors.black87, blurRadius: 12)],
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.legacy7),
          Row(
            children: [
              Icon(
                (amaterasuRoundedIconsEnabled
                    ? Icons.location_on_rounded
                    : Icons.location_on_outlined),
                size: 16,
                color: _statusColor,
              ),
              const SizedBox(width: AmaterasuSpacing.legacy6),
              Expanded(
                child: Text(
                  destination,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: _titleColor.withValues(
                      alpha: _isCompleted ? 0.68 : 0.88,
                    ),
                    fontSize: AmaterasuTextSize.bodySmall,
                    height: 1.2,
                    fontWeight: FontWeight.w600,
                    shadows: const [
                      Shadow(color: Colors.black87, blurRadius: 8),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AmaterasuSpacing.legacy5),
          Text(
            date,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: _secondaryTextColor.withValues(
                alpha: _isCompleted ? 0.72 : 0.94,
              ),
              fontSize: AmaterasuTextSize.bodySmall,
              fontWeight: FontWeight.w500,
              shadows: const [Shadow(color: Colors.black87, blurRadius: 8)],
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.legacy13),
          ClipRRect(
            borderRadius: BorderRadius.circular(AmaterasuRadius.legacy99),
            child: LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              minHeight: 4,
              backgroundColor: AmaterasuColors.white.withValues(alpha: 0.14),
              valueColor: AlwaysStoppedAnimation<Color>(_statusColor),
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.legacy9),
          Row(
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: _statusColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: _statusColor.withValues(alpha: 0.45),
                      blurRadius: 6,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AmaterasuSpacing.legacy7),
              Expanded(
                child: Text(
                  footer,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: _statusColor,
                    fontSize: AmaterasuTextSize.label,
                    height: 1.1,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.label,
    required this.color,
    required this.muted,
  });

  final String label;
  final Color color;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AmaterasuSpacing.legacy11,
        vertical: AmaterasuSpacing.legacy7,
      ),
      decoration: BoxDecoration(
        color: AmaterasuLegacySurfaces.cFF0C0807.withValues(
          alpha: muted ? 0.68 : 0.78,
        ),
        borderRadius: BorderRadius.circular(AmaterasuRadius.legacy99),
        border: Border.all(color: color.withValues(alpha: muted ? 0.55 : 0.90)),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.22), blurRadius: 8),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: color.withValues(alpha: 0.55), blurRadius: 5),
              ],
            ),
          ),
          const SizedBox(width: AmaterasuSpacing.legacy7),
          Flexible(
            child: Text(
              label.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: color,
                fontSize: AmaterasuTextSize.legacy10,
                height: 1,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.65,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// TODO(audit): C10 copertina di riserva simile in 3 file (trip_card, cover picker, panoramica): unificare solo se l'aspetto resta identico.
class _TripCoverFallback extends StatelessWidget {
  const _TripCoverFallback();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AmaterasuLegacySurfaces.cFF3A1A12,
            AmaterasuLegacySurfaces.cFF1D100C,
            AmaterasuLegacySurfaces.cFF090605,
          ],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            right: -42,
            top: -58,
            child: Container(
              width: 190,
              height: 190,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AmaterasuColors.accentOrangeSoft.withValues(alpha: 0.25),
                    AmaterasuColors.accentOrangeSoft.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
          ),
          Center(
            child: Icon(
              (amaterasuRoundedIconsEnabled
                  ? Icons.landscape_rounded
                  : Icons.landscape_outlined),
              size: 58,
              color: AmaterasuLegacyTones.cFFE7B287.withValues(alpha: 0.24),
            ),
          ),
        ],
      ),
    );
  }
}
