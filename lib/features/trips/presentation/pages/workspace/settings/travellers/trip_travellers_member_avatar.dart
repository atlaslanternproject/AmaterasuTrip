// Viaggiatori: avatar del membro e piccola etichetta
// (parte di trip_travellers_settings_page.dart).

part of 'trip_travellers_settings_page.dart';

class _MemberAvatar extends StatelessWidget {
  const _MemberAvatar({required this.photoUrl, required this.size});

  final String? photoUrl;
  final double size;

  Widget _fallback() {
    return Transform.scale(
      scale: 1.33,
      alignment: const Alignment(0, 0.10),
      child: Image.asset(
        'assets/images/profile/amaterasu_profile_fallback.png',
        fit: BoxFit.cover,
        alignment: const Alignment(0, 0.13),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final normalized = photoUrl?.trim() ?? '';

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: _accentColor, width: 1.5),
      ),
      child: ClipOval(
        child: normalized.isEmpty
            ? _fallback()
            : Image.network(
                normalized,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => _fallback(),
              ),
      ),
    );
  }
}

class _TinyBadge extends StatelessWidget {
  const _TinyBadge({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AmaterasuSpacing.sm,
        vertical: AmaterasuSpacing.legacy3,
      ),
      decoration: BoxDecoration(
        color: _accentColor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AmaterasuRadius.legacy99),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: _accentColor,
          fontSize: amaterasuSpacesV2Enabled
              ? AmaterasuTextSize.label
              : AmaterasuTextSize.legacy10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
