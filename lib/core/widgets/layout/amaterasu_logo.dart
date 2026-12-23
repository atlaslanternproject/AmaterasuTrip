// Logo dell'app in un solo posto (decisione 2 del 15/12/2026 notte): con
// amaterasuTransparentLogoEnabled il logo trasparente (mai il quadrato
// nero); spento, il logo di oggi. Due forme: completo (accesso) e marchio
// (icona di 32 px con "Amaterasu Trip" in testo vero, barre laterali).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

const _today = 'assets/branding/amaterasu_logo_completo.png';
const _full = 'assets/branding/amaterasu_logo_trasparente.png';
const _icon = 'assets/branding/amaterasu_icona_trasparente.png';

/// Height of the full logo on the sign-in pages (decision 2: 160-200).
const double amaterasuLogoFullHeight = 180;

/// Size of the icon beside the app name in the side bars.
const double amaterasuLogoIconSize = 32;

class AmaterasuLogo extends StatelessWidget {
  /// The full logo (sun, torii and name), [height] tall.
  const AmaterasuLogo.full({
    super.key,
    required this.height,
    this.transparent = amaterasuTransparentLogoEnabled,
  }) : mark = false;

  /// Icon and the app name as real text, for the side bars.
  const AmaterasuLogo.mark({
    super.key,
    this.transparent = amaterasuTransparentLogoEnabled,
  }) : mark = true,
       height = amaterasuLogoIconSize;

  final bool mark;
  final double height;
  final bool transparent;

  @override
  Widget build(BuildContext context) {
    final name = AppLocalizations.of(context)!.appName;
    if (!mark) {
      return Image.asset(
        transparent ? _full : _today,
        key: const Key('amaterasu-logo-full'),
        height: height,
        fit: BoxFit.contain,
        filterQuality: FilterQuality.medium,
        semanticLabel: name,
      );
    }
    final text = Text(
      name,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        fontFamily: 'NotoSerif',
        color: AmaterasuColors.accentAmber,
        fontSize: AmaterasuTextSize.title,
        fontWeight: FontWeight.w700,
      ),
    );
    // Blocco A (16/12): il nome intero come nella tavola, senza icona;
    // si rimpicciolisce un poco invece di troncarsi.
    if (amaterasuSpacesV2Enabled) {
      return FittedBox(
        key: const Key('amaterasu-logo-mark'),
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.centerStart,
        child: text,
      );
    }
    return Row(
      key: const Key('amaterasu-logo-mark'),
      children: [
        Image.asset(
          _icon,
          width: amaterasuLogoIconSize,
          height: amaterasuLogoIconSize,
          filterQuality: FilterQuality.medium,
          excludeFromSemantics: true,
        ),
        const SizedBox(width: AmaterasuSpacing.sm2),
        Expanded(child: text),
      ],
    );
  }
}
