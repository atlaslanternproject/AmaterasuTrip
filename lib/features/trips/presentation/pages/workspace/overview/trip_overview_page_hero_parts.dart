// Parte di trip_overview_page.dart: copertina di riserva,
// sole decorativo e bottoni dell'intestazione.

part of 'trip_overview_page.dart';

// TODO(audit): C10 copertina di riserva simile in 3 file: unificare solo se l'aspetto resta identico.
class _TripCoverFallback extends StatelessWidget {
  const _TripCoverFallback();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AmaterasuLegacySurfaces.cFF35160F,
            AmaterasuLegacySurfaces.cFF1C100D,
            AmaterasuLegacySurfaces.cFF0D0908,
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(top: 68, right: -34, child: _FallbackSun()),
          Positioned(
            left: -40,
            bottom: 40,
            child: Icon(
              (amaterasuRoundedIconsEnabled
                  ? Icons.landscape_rounded
                  : Icons.landscape_outlined),
              size: 190,
              color: AmaterasuLegacyVeils.c1AFF8A4C,
            ),
          ),
        ],
      ),
    );
  }
}

class _FallbackSun extends StatelessWidget {
  const _FallbackSun();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 190,
      height: 190,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            AmaterasuLegacyVeils.c99FF9A4E,
            AmaterasuLegacyVeils.c44E65B2A,
            AmaterasuLegacyVeils.c00E65B2A,
          ],
        ),
      ),
    );
  }
}

class _HeroButton extends StatelessWidget {
  const _HeroButton({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AmaterasuLegacyVeils.c990A0807,
      shape: const CircleBorder(
        side: BorderSide(color: AmaterasuLegacyVeils.c664B2A20),
      ),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(icon, color: AmaterasuColors.textCream, size: 23),
        ),
      ),
    );
  }
}

/// Giro 20 (S17): on tablet and computer the cover is as wide as the
/// content below, with the same edge and rounded corners.
Widget _tripHomeCover(BuildContext context, Widget cover) {
  if (!amaterasuPuntiMinoriEnabled ||
      AmaterasuLayout.formatOf(MediaQuery.sizeOf(context).width) ==
          AmaterasuFormat.phone) {
    return cover;
  }
  return Padding(
    key: const Key('trip-home-cover-framed'),
    padding: const EdgeInsets.fromLTRB(
      AmaterasuSpacing.pageEdge,
      AmaterasuSpacing.md,
      AmaterasuSpacing.pageEdge,
      0,
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(AmaterasuRadius.lg),
      child: cover,
    ),
  );
}
