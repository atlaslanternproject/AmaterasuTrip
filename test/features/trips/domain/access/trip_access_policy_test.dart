// Test automatici di trip_access_policy (trips/domain/access).
// Casi, ad esempio: "OWNER can delete a trip", "TRAVELER cannot delete a trip".

import 'package:flutter_test/flutter_test.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_access.dart';

void main() {
  test('OWNER can delete a trip', () {
    expect(
      TripAccessPolicy.can(
        role: TripRole.owner,
        permission: TripPermission.deleteTrip,
      ),
      isTrue,
    );
  });

  test('TRAVELER cannot delete a trip', () {
    expect(
      TripAccessPolicy.can(
        role: TripRole.traveler,
        permission: TripPermission.deleteTrip,
      ),
      isFalse,
    );
  });

  // Con i ruoli 2.1.0 accesi vale la tabella unica (trip_roles_test.dart).
  test(
    'all other TRAVELER permissions remain unchanged',
    skip: amaterasuRuoliEnabled,
    () {
      for (final permission in TripPermission.values) {
        if (permission == TripPermission.deleteTrip) {
          continue;
        }

        expect(
          TripAccessPolicy.can(role: TripRole.traveler, permission: permission),
          isTrue,
          reason: 'Unexpected restriction: $permission',
        );
      }
    },
  );

  test(
    'with the 2.1.0 roles, Can edit sees and exports but does not manage the trip',
    skip: !amaterasuRuoliEnabled,
    () {
      bool can(TripPermission p) =>
          TripAccessPolicy.can(role: TripRole.traveler, permission: p);
      expect(can(TripPermission.viewSettings), isTrue);
      expect(can(TripPermission.exportTrip), isTrue);
      expect(can(TripPermission.editInformation), isFalse);
      expect(can(TripPermission.manageInvitations), isFalse);
      expect(can(TripPermission.manageStatus), isFalse);
    },
  );
}
