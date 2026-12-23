// Registro leggibile (ottavo giro, blocco C): ogni cambiamento diventa una
// frase italiana, senza identificativi né nomi tecnici dei campi; le
// modifiche avanti e indietro della stessa persona sullo stesso elemento
// nello stesso minuto si uniscono in una voce sola. Solo come si mostra.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_audit_data.dart';

typedef TripAuditChange = ({String field, String before, String after});

/// Readable name of a field; null = not shown (technical or unknown).
String? tripAuditFieldV2(AppLocalizations l10n, String field) =>
    switch (field) {
      'name' => l10n.auditFieldName,
      'title' => l10n.auditFieldTitle,
      'text' || 'body' => l10n.auditFieldText,
      'status' => l10n.auditFieldStatus,
      'date' || 'reservationDate' => l10n.auditFieldDate,
      'time' || 'reservationTime' => l10n.auditFieldTime,
      'notes' => l10n.auditFieldNotes,
      'expenseId' => l10n.auditFieldExpense,
      'items' || 'checklist' => l10n.auditFieldItems,
      'votes' => l10n.auditFieldVotes,
      'bookingCode' || 'confirmationCode' => l10n.auditFieldBookingCode,
      'departureDate' || 'departureTime' => l10n.auditFieldDeparture,
      'arrivalDate' || 'arrivalTime' => l10n.auditFieldArrival,
      'estimatedCostMinorUnits' => l10n.auditFieldCost,
      'zone' || 'area' => l10n.auditFieldZoneV2,
      'quantity' => l10n.auditFieldQuantityV2,
      'category' || 'type' => l10n.auditFieldCategoryV2,
      'address' || 'location' || 'place' || 'city' => l10n.auditFieldPlaceV2,
      'phone' => l10n.auditFieldPhoneV2,
      'website' || 'url' || 'link' => l10n.auditFieldLinkV2,
      'description' || 'caption' => l10n.auditFieldDescriptionV2,
      'day' || 'dayIndex' => l10n.auditFieldDayV2,
      'rating' => l10n.auditFieldRatingV2,
      // Giro 11 (F2): the number of a flight or a train.
      'number' when amaterasuUltimiSeiEnabled => l10n.auditFieldNumberV2,
      _ => null,
    };

final _isoDate = RegExp(r'^\d{4}-\d{2}-\d{2}T');

/// One sentence for a change; null = not shown. [nameOf] turns a person's
/// identifier into the username, [dateOf] writes a date.
String? tripAuditChangeLine(
  AppLocalizations l10n,
  TripAuditChange c, {
  required String Function(String uid) nameOf,
  required String Function(DateTime at) dateOf,
}) {
  final f = c.field;
  // Who did it: the name of the person, never the identifier.
  if (f.endsWith('Uid') || f.endsWith('Uids')) {
    if (f != 'assignedToUid' && f != 'paidByUid') return null;
    final who = c.after.isEmpty ? l10n.auditNobodyV2 : nameOf(c.after);
    return l10n.auditChangeSetV2(
      f == 'paidByUid' ? l10n.auditFieldPaidByV2 : l10n.auditFieldAssignedV2,
      who,
    );
  }
  final flag = c.after == 'true' || c.after == 'false';
  if (flag && (c.before.isEmpty || c.before == 'true' || c.before == 'false')) {
    final on = c.after == 'true';
    return switch (f) {
      'bought' ||
      'purchased' => on ? l10n.auditBoughtV2 : l10n.auditNotBoughtV2,
      'done' ||
      'checked' ||
      'completed' ||
      'isDone' => on ? l10n.auditDoneV2 : l10n.auditNotDoneV2,
      'visited' => on ? l10n.auditVisitedV2 : l10n.auditNotVisitedV2,
      _ => null,
    };
  }
  final label = tripAuditFieldV2(l10n, f);
  if (label == null) return null;
  String show(String v) =>
      _isoDate.hasMatch(v) ? dateOf(DateTime.parse(v).toLocal()) : v;
  final structured =
      RegExp(r'^[\[{]').hasMatch(c.after) ||
      RegExp(r'^[\[{]').hasMatch(c.before) ||
      f == 'estimatedCostMinorUnits' ||
      f.endsWith('Id');
  if (c.after.isEmpty) return l10n.auditChangeSetV2(label, l10n.auditRemovedV2);
  if (structured) return l10n.auditChangeSetV2(label, l10n.auditChangedV2);
  if (c.before.isEmpty) return l10n.auditChangeSetV2(label, show(c.after));
  return l10n.auditChangeFromToV2(label, show(c.before), show(c.after));
}

bool _sameMinute(DateTime? a, DateTime? b) =>
    a != null &&
    b != null &&
    a.difference(b).inSeconds.abs() < 60 &&
    a.minute == b.minute;

/// Joins edits of the same item, by the same person, in the same minute
/// ([entries] newest first): each field keeps the oldest "before" and the
/// newest "after"; a field put back as it was disappears.
List<TripAuditEntry> tripAuditMerge(List<TripAuditEntry> entries) {
  final out = <TripAuditEntry>[];
  for (final e in entries) {
    final last = out.isEmpty ? null : out.last;
    final join =
        last != null &&
        last.action == 'update' &&
        e.action == 'update' &&
        last.itemId == e.itemId &&
        last.section == e.section &&
        last.actorUid == e.actorUid &&
        _sameMinute(last.at, e.at);
    if (!join) {
      out.add(e);
      continue;
    }
    // [e] is older: its "before" wins, the newer "after" stays.
    final byField = <String, TripAuditChange>{
      for (final c in last.changes) c.field: c,
    };
    for (final c in e.changes) {
      final newer = byField[c.field];
      byField[c.field] = (
        field: c.field,
        before: c.before,
        after: newer?.after ?? c.after,
      );
    }
    out[out.length - 1] = TripAuditEntry(
      id: last.id,
      section: last.section,
      itemId: last.itemId,
      itemName: last.itemName.isEmpty ? e.itemName : last.itemName,
      action: 'update',
      actorUid: last.actorUid,
      at: last.at,
      changes: [
        for (final c in byField.values)
          if (c.before != c.after) c,
      ],
    );
  }
  return out;
}
