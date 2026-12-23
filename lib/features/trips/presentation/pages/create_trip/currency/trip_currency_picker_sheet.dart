// Foglio in basso per cercare e scegliere la valuta.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import '../destination/services/destination_places_service.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';

class TripCurrencyPickerSheet extends StatefulWidget {
  const TripCurrencyPickerSheet({
    super.key,
    required this.currencies,
    required this.selectedCurrency,
    required this.title,
    required this.searchHint,
    required this.noResultsText,
  });

  final List<TripCurrency> currencies;
  final String? selectedCurrency;
  final String title;
  final String searchHint;
  final String noResultsText;

  @override
  State<TripCurrencyPickerSheet> createState() =>
      _TripCurrencyPickerSheetState();
}

class _TripCurrencyPickerSheetState extends State<TripCurrencyPickerSheet> {
  static const Color _fieldColor = AmaterasuColors.surfaceRaised;
  static const Color _borderColor = AmaterasuColors.borderWarm;
  static const Color _titleColor = AmaterasuColors.textPrimary;
  static const Color _secondaryTextColor = AmaterasuColors.textSecondary;
  static const Color _accentColor = AmaterasuColors.accentFlame;

  final TextEditingController _searchController = TextEditingController();

  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<TripCurrency> get _filteredCurrencies {
    final query = _query.trim().toLowerCase();

    if (query.isEmpty) {
      return widget.currencies;
    }

    return widget.currencies.where((currency) {
      return currency.code.toLowerCase().contains(query) ||
          currency.name.toLowerCase().contains(query) ||
          currency.symbol.toLowerCase().contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final currencies = _filteredCurrencies;

    return FractionallySizedBox(
      heightFactor: 0.78,
      child: Column(
        children: [
          // Giro 11 (C1): no drag handle in the centred popup.
          if (!amaterasuEditorCentraleEnabled) ...[
            const SizedBox(height: AmaterasuSpacing.legacy10),
            Container(
              width: 42,
              height: 4,
              decoration: BoxDecoration(
                color: _secondaryTextColor.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(AmaterasuRadius.pill),
              ),
            ),
          ],
          const SizedBox(height: AmaterasuSpacing.legacy18),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AmaterasuSpacing.legacy20,
            ),
            child: Text(
              widget.title,
              style: const TextStyle(
                color: _titleColor,
                fontSize: AmaterasuTextSize.title,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.md),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AmaterasuSpacing.md,
            ),
            child: TextField(
              controller: _searchController,
              autofocus: false,
              textInputAction: TextInputAction.search,
              style: const TextStyle(
                color: _titleColor,
                fontSize: AmaterasuTextSize.legacy15,
              ),
              cursorColor: _accentColor,
              onChanged: (value) {
                setState(() {
                  _query = value;
                });
              },
              decoration: InputDecoration(
                hintText: widget.searchHint,
                hintStyle: TextStyle(
                  color: _secondaryTextColor.withValues(alpha: 0.7),
                ),
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: _secondaryTextColor,
                ),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        tooltip: MaterialLocalizations.of(
                          context,
                        ).closeButtonTooltip,
                        onPressed: () {
                          _searchController.clear();

                          setState(() {
                            _query = '';
                          });
                        },
                        icon: const Icon(
                          Icons.close_rounded,
                          color: _secondaryTextColor,
                        ),
                      )
                    : null,
                filled: true,
                fillColor: _fieldColor,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AmaterasuSpacing.md,
                  vertical: AmaterasuSpacing.legacy15,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
                  borderSide: const BorderSide(color: _borderColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
                  borderSide: const BorderSide(color: _accentColor, width: 1.2),
                ),
              ),
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.legacy14),
          Expanded(
            child: currencies.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AmaterasuSpacing.lg),
                      child: Text(
                        widget.noResultsText,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: _secondaryTextColor,
                          fontSize: AmaterasuTextSize.body,
                        ),
                      ),
                    ),
                  )
                : ListView.separated(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: const EdgeInsets.fromLTRB(
                      AmaterasuSpacing.md,
                      0,
                      AmaterasuSpacing.md,
                      AmaterasuSpacing.lg,
                    ),
                    itemCount: currencies.length,
                    separatorBuilder: (_, _) => Divider(
                      height: 1,
                      color: _secondaryTextColor.withValues(alpha: 0.12),
                    ),
                    itemBuilder: (context, index) {
                      final currency = currencies[index];

                      final selectedCode = widget.selectedCurrency
                          ?.trim()
                          .toUpperCase()
                          .split(RegExp(r'[\s·\-]+'))
                          .first;
                      final isSelected =
                          selectedCode == currency.code.toUpperCase();

                      return ListTile(
                        onTap: () => Navigator.of(context).pop(currency),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: AmaterasuSpacing.legacy10,
                          vertical: AmaterasuSpacing.legacy3,
                        ),
                        leading: Container(
                          width: 42,
                          height: 42,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(
                                    0xFFD96C32,
                                  ).withValues(alpha: 0.12)
                                : _fieldColor,
                            borderRadius: BorderRadius.circular(
                              AmaterasuRadius.sm2,
                            ),
                            border: Border.all(
                              color: isSelected
                                  ? const Color(
                                      0xFFD96C32,
                                    ).withValues(alpha: 0.55)
                                  : _borderColor,
                            ),
                          ),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Padding(
                              padding: const EdgeInsets.all(
                                AmaterasuSpacing.legacy6,
                              ),
                              child: Text(
                                currency.symbol,
                                style: const TextStyle(
                                  color: _accentColor,
                                  fontSize: AmaterasuTextSize.legacy18,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                        ),
                        title: Text(
                          currency.code,
                          style: const TextStyle(
                            color: _titleColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        subtitle: Text(
                          currency.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: _secondaryTextColor),
                        ),
                        trailing: isSelected
                            ? const Icon(
                                Icons.check_circle_rounded,
                                color: _accentColor,
                              )
                            : const Icon(
                                Icons.chevron_right_rounded,
                                color: _secondaryTextColor,
                                size: 20,
                              ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
