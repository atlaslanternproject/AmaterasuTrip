// Viaggio di prova (quinto giro, scelta 5): i dati finti di
// test/fixtures/viaggio_prova.json sono coerenti (quote e anticipi che
// sommano al totale, interi, date dentro il viaggio, solo OWNER e
// TRAVELER, solo username). Li usa anche tool/crea_viaggio_prova.cjs.

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> viaggioProva() =>
    jsonDecode(File('test/fixtures/viaggio_prova.json').readAsStringSync())
        as Map<String, dynamic>;

int _sum(Map<String, dynamic> m) =>
    m.values.fold(0, (a, b) => a + (b as int));

void main() {
  final data = viaggioProva();
  final trip = data['trip'] as Map<String, dynamic>;
  final members = (data['members'] as List).cast<Map<String, dynamic>>();
  final expenses = (data['expenses'] as List).cast<Map<String, dynamic>>();

  test('persone: un OWNER, gli altri TRAVELER, solo username', () {
    expect(members.where((m) => m['role'] == 'OWNER'), hasLength(1));
    expect(
      members.map((m) => m['role']).toSet().difference({'OWNER', 'TRAVELER'}),
      isEmpty,
    );
    for (final m in members) {
      expect(m.keys.toSet(), {'uid', 'username', 'role'});
    }
    expect(trip['memberUids'], [for (final m in members) m['uid']]);
  });

  test('spese: quote e anticipi sommano al totale, in interi', () {
    for (final e in expenses) {
      final total = (e['total'] as Map)['minorUnits'] as int;
      expect(_sum(e['shares'] as Map<String, dynamic>), total, reason: e['id']);
      expect(
        _sum(e['advances'] as Map<String, dynamic>),
        total,
        reason: e['id'],
      );
      expect(
        (e['shares'] as Map).keys.toSet(),
        (e['participantUids'] as List).toSet(),
      );
    }
  });

  test('spese dentro le date del viaggio', () {
    final start = DateTime.parse(trip['startDate'] as String);
    final end = DateTime.parse(trip['endDate'] as String);
    for (final e in expenses) {
      final day = DateTime.parse(e['day'] as String);
      expect(day.isBefore(start) || day.isAfter(end), isFalse);
    }
  });
}
