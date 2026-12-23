// Riga di "Sul dispositivo" in Dati offline: icona tonda, titolo e
// sottotitolo; dal blocco F anche un'azione a destra (trailing).
// Giro 11 (E1): con l'interruttore è AmaterasuSettingsTile.

part of 'data_storage_page.dart';

class _StorageItem extends StatelessWidget {
  const _StorageItem({
    super.key,
    this.onTap,
    this.trailing,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.enabled,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool enabled;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    // Giro 11 (E1): the one settings card.
    if (amaterasuImpostazioniUnicheEnabled) {
      return AmaterasuSettingsTile(
        icon: icon,
        title: title,
        subtitle: subtitle,
        onTap: onTap,
        enabled: enabled,
        trailing: trailing,
      );
    }
    final color = enabled
        ? DataStoragePage._accentColor
        : DataStoragePage._disabledColor;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: DataStoragePage._sectionColor,
          borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
          border: Border.all(color: DataStoragePage._borderColor),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AmaterasuSpacing.legacy14,
          vertical: AmaterasuSpacing.legacy13,
        ),
        child: Row(
          children: [
            amaterasuImpostazioniTavoleEnabled
                ? AmaterasuIconBadge(
                    icon: icon,
                    color: color,
                    size: 40,
                    iconSize: 20,
                  )
                : Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: color.withValues(alpha: 0.65)),
                    ),
                    child: Icon(icon, color: color, size: 20),
                  ),
            const SizedBox(width: AmaterasuSpacing.legacy14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: color,
                      fontSize: AmaterasuTextSize.legacy15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: AmaterasuSpacing.xs),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: color,
                      fontSize: AmaterasuTextSize.label,
                      height: 1.25,
                    ),
                  ),
                ],
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    );
  }
}
