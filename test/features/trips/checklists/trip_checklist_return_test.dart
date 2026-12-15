// Test delle checklist Prima / Dopo (blocco D): la Valigia del ritorno
// copia la Valigia con gli stessi id e senza spunte, la Valigia resta
// com'è; "Ne manca" confronta le quantità; le liste si dividono per fase.

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/checklists/models/trip_checklist.dart';
import 'package:amaterasutrip/features/trips/checklists/models/trip_checklist_templates.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/checklists/widgets/trip_checklist_phase.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/checklists/widgets/trip_checklist_return.dart';

const _shoes = TripChecklistEntry(
  id: 'e2',
  text: 'Scarpe comode',
  category: 'Vestiti',
  quantity: 2,
  done: true,
);

const _packing = TripChecklist(
  id: 'p',
  tripId: 't',
  createdByUid: 'u',
  title: 'Valigia',
  template: 'packing',
  categories: ['Vestiti'],
  entries: {'e2': _shoes},
);

void main() {
  test('la Valigia del ritorno copia la Valigia', () {
    final back = TripChecklistTemplates.returnFrom(
      _packing,
      tripId: 't',
      authorUid: 'u',
      title: 'Ritorno',
      isPrivate: false,
    );
    expect(back.id, isEmpty);
    expect(back.template, 'returnPacking');
    expect(back.entries['e2']?.quantity, 2);
    expect(back.entries['e2']?.done, isFalse);
    expect(_packing.entries['e2']?.done, isTrue);
    expect(tripChecklistIsReturn(back), isTrue);
  });

  test('ne manca', () {
    expect(tripChecklistMissing(_shoes, _shoes.copyWith(quantity: 1)), 1);
    expect(tripChecklistMissing(_shoes, _shoes), 0);
    expect(tripChecklistMissing(null, _shoes), 0);
  });

  test('Prima e Dopo', () {
    const after = TripChecklist(
      tripId: 't',
      createdByUid: 'u',
      title: 'Dopo',
      template: 'afterTrip',
    );
    expect(tripChecklistsOfPhase([_packing, after], false), [_packing]);
    expect(tripChecklistsOfPhase([_packing, after], true), [after]);
    expect(TripChecklistTemplates.packingOf([after, _packing]), _packing);
  });
}
