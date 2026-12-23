// Origine di un elemento creato da un'altra sezione (1.124.0): stesso
// principio delle spese collegate (sezione + id). Un ristorante o un luogo
// "trasformato" da un'attività della bucket list, un articolo di Shopping
// nato da una voce di checklist (con l'id della lista). Solo collegamento:
// l'elemento di partenza non cambia. Campi piatti, controllati dalle regole
// (sectionOrigin).

class TripSectionOrigin {
  const TripSectionOrigin({
    required this.section,
    required this.id,
    this.parentId,
  });

  /// 'bucketList' or 'checklists'.
  final String section;
  final String id;

  /// The checklist of an entry.
  final String? parentId;

  static const keys = ['originSection', 'originId', 'originParentId'];

  Map<String, dynamic> toMap() => {
    'originSection': section,
    'originId': id,
    'originParentId': ?parentId,
  };

  static TripSectionOrigin? fromMap(Map<String, dynamic> data) {
    final section = data['originSection'];
    final id = data['originId'];
    if (section is! String || id is! String) return null;
    final parent = data['originParentId'];
    return TripSectionOrigin(
      section: section,
      id: id,
      parentId: parent is String ? parent : null,
    );
  }

  bool isFrom(String section, String id) =>
      this.section == section && this.id == id;
}
