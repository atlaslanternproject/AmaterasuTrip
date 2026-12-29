// Una voce della checklist in linea: casella da spuntare, testo (toccandolo
// si modifica), casella della quantità in cui si scrive il numero e
// assegnatario (username).

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/links/amaterasu_link_chip.dart';
import 'package:flutter/services.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/checklists/models/trip_checklist.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class TripChecklistEntryRow extends StatefulWidget {
  const TripChecklistEntryRow({
    super.key,
    required this.entry,
    required this.assigneeName,
    required this.onToggle,
    required this.onQuantity,
    required this.onOpen,
    this.trailing,
    this.readOnly = false,
  });

  /// Giro 20 (punto 52): Solo lettura sees the entry, changes nothing.
  final bool readOnly;

  final TripChecklistEntry entry;
  final String? assigneeName;
  final VoidCallback onToggle;
  final ValueChanged<int?> onQuantity;
  final VoidCallback onOpen;

  /// "Aggiungi a Shopping" / "In Shopping" (1.125.0).
  final Widget? trailing;

  @override
  State<TripChecklistEntryRow> createState() => _TripChecklistEntryRowState();
}

class _TripChecklistEntryRowState extends State<TripChecklistEntryRow> {
  late final _quantity = TextEditingController(
    text: widget.entry.quantity?.toString() ?? '',
  );

  @override
  void didUpdateWidget(TripChecklistEntryRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    final text = widget.entry.quantity?.toString() ?? '';
    if (oldWidget.entry.quantity != widget.entry.quantity &&
        _quantity.text != text) {
      _quantity.text = text;
    }
  }

  @override
  void dispose() {
    _quantity.dispose();
    super.dispose();
  }

  void _saveQuantity() {
    final value = int.tryParse(_quantity.text.trim());
    final quantity = value == null || value < 1 ? null : value.clamp(1, 999);
    if (quantity != widget.entry.quantity) widget.onQuantity(quantity);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final entry = widget.entry;
    final id = entry.id;
    final name = widget.assigneeName;
    return Row(
      children: [
        Checkbox(
          key: Key('checklist-check-$id'),
          value: entry.done,
          activeColor: AmaterasuColors.accentBudget,
          onChanged: widget.readOnly ? null : (_) => widget.onToggle(),
        ),
        Expanded(
          child: InkWell(
            key: Key('checklist-entry-$id'),
            onTap: widget.readOnly ? null : widget.onOpen,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: AmaterasuSpacing.sm,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entry.text,
                    style: TextStyle(
                      color: entry.done
                          ? AmaterasuColors.textMuted
                          : AmaterasuColors.textPrimary,
                      fontSize: AmaterasuTextSize.body,
                      decoration: entry.done
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  if (name != null)
                    Text(
                      name,
                      style: const TextStyle(
                        color: AmaterasuColors.accentGold,
                        fontSize: AmaterasuTextSize.label,
                      ),
                    ),
                  if (entry.usefulLinks.isNotEmpty)
                    Wrap(
                      spacing: 6,
                      children: [
                        for (final link in entry.usefulLinks)
                          AmaterasuLinkChip(link: link),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(
          // Giro 20 (punto 23): room for "×12".
          width: amaterasuPulsantiVeriEnabled ? 76 : 52,
          child: Focus(
            onFocusChange: (focused) {
              if (!focused) _saveQuantity();
            },
            child: TextField(
              key: Key('checklist-qty-$id'),
              controller: _quantity,
              readOnly: widget.readOnly,
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(3),
              ],
              onSubmitted: (_) => _saveQuantity(),
              decoration: InputDecoration(
                isDense: true,
                hintText: l10n.checklistQuantityHint,
                // Blocco D (tavola ChecklistDettaglio): "×2".
                prefixText: amaterasuSectionsV2Enabled ? '×' : null,
                border: const OutlineInputBorder(),
              ),
            ),
          ),
        ),
        ?widget.trailing,
      ],
    );
  }
}
