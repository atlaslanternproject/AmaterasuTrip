// Pagina Viaggi: la testata con il titolo e lo scorrimento della pagina
// (parte di trips_page.dart).

part of 'trips_page.dart';

extension _TripsPageHeader on TripsPage {
  Widget _buildHeader(BuildContext context, AppLocalizations l10n) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            l10n.tripsTitle,
            style: const TextStyle(
              color: TripsPage._titleColor,
              fontSize: AmaterasuTextSize.legacy32,
              fontFamily: AmaterasuFonts.title,
              height: 1.05,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.9,
            ),
          ),
        ),
        const SizedBox(width: AmaterasuSpacing.sm),
        const SizedBox(width: AmaterasuSpacing.sm),
        Material(
          color: TripsPage._accentColor,
          borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
          child: InkWell(
            onTap: () => context.push('/trips/create'),
            borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AmaterasuSpacing.legacy15,
                vertical: AmaterasuSpacing.sm2,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.add_rounded,
                    color: AmaterasuLegacyTones.cFFFFF4E8,
                    size: 21,
                  ),
                  const SizedBox(width: AmaterasuSpacing.legacy7),
                  Text(
                    l10n.tripsNewTrip,
                    style: const TextStyle(
                      color: AmaterasuLegacyTones.cFFFFF4E8,
                      fontSize: AmaterasuTextSize.body,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _TripsScrollBehavior extends ScrollBehavior {
  const _TripsScrollBehavior();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }
}
