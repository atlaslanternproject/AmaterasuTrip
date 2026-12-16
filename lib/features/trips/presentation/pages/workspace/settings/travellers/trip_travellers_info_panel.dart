// Viaggiatori: pannello info su computer (terzo giro, blocco A): la stessa
// scheda del membro, mai vuota (il primo, poi quello toccato)
// (parte di trip_travellers_settings_page.dart).

part of 'trip_travellers_settings_page.dart';

extension _TravellersInfoPanel on _TripTravellersSettingsPageState {
  /// Uid shown in the panel: the picked member or the first one.
  String? _shownUid(List<TripMember> members) {
    if (!amaterasuViaggiatoriV2Enabled || members.isEmpty) return null;
    return members.any((m) => m.uid == _pickedUid)
        ? _pickedUid
        : members.first.uid;
  }

  Widget? _panel(List<TripMember>? members, TripAccess? access) {
    final list = members ?? const <TripMember>[];
    final uid = _shownUid(list);
    if (uid == null) return null;
    final member = list.firstWhere((m) => m.uid == uid);
    return KeyedSubtree(
      key: Key('travellers-info-${member.uid}'),
      child: _memberSheet(
        member,
        isCurrentUser: ref.read(firebaseAuthProvider).currentUser?.uid == uid,
        canManage: access?.can(TripPermission.manageTravellers) ?? false,
        embedded: true,
      ),
    );
  }
}
