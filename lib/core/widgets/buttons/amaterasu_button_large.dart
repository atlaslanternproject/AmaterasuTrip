// Variante grande di AmaterasuButton (alta 56, tutta larghezza, con
// caricamento): prima era AmaterasuPrimaryButton. Spenta la grafica nuova
// resta identica (arancio E5482E); accesa usa l'arancio unico dei pulsanti.

part of 'amaterasu_button.dart';

extension _AmaterasuButtonLarge on AmaterasuButton {
  Widget _buildLarge() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: loading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: amaterasuNewThemeEnabled
              ? AmaterasuColors.accentBudget
              : AmaterasuColors.primary,
          foregroundColor:
              amaterasuNewThemeEnabled || amaterasuReadableButtonsEnabled
              ? AmaterasuColors.onAccent
              : AmaterasuColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AmaterasuRadius.md),
          ),
        ),
        child: loading
            ? const SizedBox(width: 22, height: 22, child: AmaterasuLoader())
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (leading != null) ...[
                    leading!,
                    const SizedBox(width: AmaterasuSpacing.sm2),
                  ],
                  // Flexible: a long label (or large text) wraps instead of
                  // overflowing; when it fits nothing changes.
                  Flexible(
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: AmaterasuTextSize.legacy18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
