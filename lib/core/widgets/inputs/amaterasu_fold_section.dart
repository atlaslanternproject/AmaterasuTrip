// Sezione a tendina degli editor: icona, titolo e freccia; da chiusa
// mostra una riga di riepilogo. Con [forceOpen] resta aperta (es. quando
// contiene un errore). Stesso aspetto dei blocchi degli editor.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_block_stack.dart';

class AmaterasuFoldSection extends StatefulWidget {
  const AmaterasuFoldSection({
    super.key,
    required this.title,
    required this.icon,
    required this.children,
    this.summary,
    this.initiallyOpen = true,
    this.forceOpen = false,
  });

  final String title;
  final IconData icon;
  final List<Widget> children;

  /// One line shown when the section is closed.
  final String? summary;
  final bool initiallyOpen;
  final bool forceOpen;

  @override
  State<AmaterasuFoldSection> createState() => _AmaterasuFoldSectionState();
}

class _AmaterasuFoldSectionState extends State<AmaterasuFoldSection> {
  late bool _open = widget.initiallyOpen;

  bool get _shown => _open || widget.forceOpen;

  @override
  Widget build(BuildContext context) {
    final summary = widget.summary;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: AmaterasuSpacing.sm2),
      decoration: BoxDecoration(
        color: AmaterasuColors.surfaceRaised,
        borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
        border: Border.all(color: AmaterasuColors.borderWarm),
      ),
      // Lancio 2.0.0: the taps (header and rows inside) paint their ink on
      // the box instead of under it.
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
              onTap: () => setState(() => _open = !_shown),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AmaterasuSpacing.legacy14,
                  AmaterasuSpacing.sm2,
                  AmaterasuSpacing.sm,
                  AmaterasuSpacing.sm2,
                ),
                child: Row(
                  children: [
                    Icon(
                      widget.icon,
                      size: 18,
                      color: AmaterasuColors.accentBudget,
                    ),
                    const SizedBox(width: AmaterasuSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.title,
                            style: const TextStyle(
                              color: AmaterasuColors.textPrimary,
                              fontSize: AmaterasuTextSize.legacy16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          if (!_shown && summary != null && summary.isNotEmpty)
                            Text(
                              summary,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: AmaterasuColors.textSecondary,
                                fontSize: AmaterasuTextSize.bodySmall,
                              ),
                            ),
                        ],
                      ),
                    ),
                    Icon(
                      _shown
                          ? (amaterasuRoundedIconsEnabled
                                ? Icons.expand_less_rounded
                                : Icons.expand_less)
                          : (amaterasuRoundedIconsEnabled
                                ? Icons.expand_more_rounded
                                : Icons.expand_more),
                      color: AmaterasuColors.textSecondary,
                    ),
                  ],
                ),
              ),
            ),
            if (_shown)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AmaterasuSpacing.legacy14,
                  0,
                  AmaterasuSpacing.legacy14,
                  AmaterasuSpacing.legacy14,
                ),
                child: AmaterasuBlockStack(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: widget.children,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
