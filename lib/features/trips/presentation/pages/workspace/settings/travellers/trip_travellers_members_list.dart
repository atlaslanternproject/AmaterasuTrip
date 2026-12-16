// Viaggiatori: elenco dei membri con caricamento, errore e vuoto
// (parte di trip_travellers_settings_page.dart).

part of 'trip_travellers_settings_page.dart';

extension _TravellersMembersList on _TripTravellersSettingsPageState {
  Widget _members(
    AppLocalizations l10n,
    AsyncValue<List<TripMember>> membersAsync,
    TripAccess? access,
  ) => membersAsync.when(
    loading: () => const Padding(
      padding: EdgeInsets.symmetric(vertical: AmaterasuSpacing.xl),
      child: Center(child: AmaterasuLoader()),
    ),
    error: (error, stackTrace) => _MessageCard(
      icon: Icons.error_outline_rounded,
      message: error is FirebaseFunctionsException
          ? '${l10n.tripTravellersLoadError} (${error.code})'
          : l10n.tripTravellersLoadError,
    ),
    data: (members) {
      if (members.isEmpty) {
        return _MessageCard(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.group_off_rounded
              : Icons.group_off_outlined),
          message: l10n.tripTravellersEmpty,
        );
      }

      return Column(
        children: [
          for (var index = 0; index < members.length; index++) ...[
            _MemberCard(
              member: members[index],
              currentUser: ref.read(firebaseAuthProvider).currentUser,
              l10n: l10n,
              busy: _busyMemberUid == members[index].uid,
              picked: _shownUid(members) == members[index].uid,
              onTap: () => _tapMember(members[index], access),
            ),
            if (index != members.length - 1)
              const SizedBox(height: AmaterasuSpacing.legacy10),
          ],
        ],
      );
    },
  );
}
