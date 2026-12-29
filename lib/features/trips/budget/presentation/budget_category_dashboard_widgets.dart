// Parte di budget_category_dashboard.dart: piccoli widget
// (schede e indicatori) della dashboard.

// ignore_for_file: invalid_use_of_protected_member
part of 'budget_category_dashboard.dart';

extension _BudgetCategoryDashboardStateWidgets
    on _BudgetCategoryDashboardState {
  Widget _tab(String label, IconData icon, bool personal) {
    final chosen = _chartPersonal == personal;
    return Expanded(
      child: Material(
        color: chosen
            ? _BudgetCategoryDashboardState._orange
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => setState(() => _ownPersonal = personal),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: AmaterasuSpacing.legacy13,
              horizontal: AmaterasuSpacing.legacy7,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 18,
                  color: chosen
                      ? _BudgetCategoryDashboardState._dark
                      : _BudgetCategoryDashboardState._muted,
                ),
                const SizedBox(width: AmaterasuSpacing.legacy7),
                Flexible(
                  child: Text(
                    label,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: chosen ? FontWeight.w700 : FontWeight.w500,
                      color: chosen
                          ? _BudgetCategoryDashboardState._dark
                          : _BudgetCategoryDashboardState._cream,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// The number tiles: 220 wide; on a phone (two do not fit) each one is as
  /// wide as the card (quinto giro, blocco G, amaterasuSpeseTavoleEnabled).
  Widget _metricsWrap(List<Widget> children) {
    Widget wrap(List<Widget> items) =>
        Wrap(spacing: 10, runSpacing: 10, children: items);
    if (!amaterasuSpeseTavoleEnabled) return wrap(children);
    // Giro 20 (D28): four tiles go 4 in a row or 2 and 2, never 3 and 1.
    if (amaterasuPuntiMinoriEnabled && children.length == 4) {
      return LayoutBuilder(
        builder: (context, box) {
          final n = box.maxWidth >= 4 * 220 + 30
              ? 4
              : box.maxWidth >= 2 * 220 + 10
              ? 2
              : 1;
          final width = (box.maxWidth - (n - 1) * 10) / n;
          return wrap([
            for (final child in children) SizedBox(width: width, child: child),
          ]);
        },
      );
    }
    return LayoutBuilder(
      builder: (context, box) => box.maxWidth >= 2 * 220 + 10
          ? wrap(children)
          : wrap([
              for (final child in children)
                SizedBox(width: box.maxWidth, child: child),
            ]),
    );
  }

  Widget _overviewMetric(
    String label,
    String value, {
    bool accent = false,
    String? info,
    VoidCallback? onTap,
    Widget? below,
  }) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      width: 220,
      padding: const EdgeInsets.all(AmaterasuSpacing.legacy14),
      decoration: BoxDecoration(
        color: AmaterasuColors.surfaceTooltip,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: AmaterasuColors.borderStrong),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          budgetInfoLabel(
            label,
            info,
            const TextStyle(
              color: _BudgetCategoryDashboardState._muted,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.legacy6),
          _tappable(
            onTap,
            Text(
              value,
              style: TextStyle(
                color: accent
                    ? _BudgetCategoryDashboardState._gold
                    : _BudgetCategoryDashboardState._cream,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
            l10n,
          ),
          ?below,
        ],
      ),
    );
  }

  /// A number that opens "come si arriva a questo numero" (quinto giro).
  Widget _tappable(VoidCallback? onTap, Widget number, AppLocalizations l10n) =>
      onTap == null
      ? number
      // Giro 20 (S33): one (i) per tile, the one of the title.
      : amaterasuPuntiMinoriEnabled
      ? Tooltip(
          message: l10n.soldiExplainHint,
          child: InkWell(onTap: onTap, child: number),
        )
      : Tooltip(
          message: l10n.soldiExplainHint,
          child: InkWell(
            onTap: onTap,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(child: number),
                const SizedBox(width: AmaterasuSpacing.xs),
                const Icon(
                  Icons.info_outline_rounded,
                  size: 16,
                  color: _BudgetCategoryDashboardState._muted,
                ),
              ],
            ),
          ),
        );
}
