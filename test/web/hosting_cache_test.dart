// Controlla la cache del sito in firebase.json: pagina principale, percorsi
// dell'app e codice ricontrollati a ogni apertura (no-cache); immagini, font
// e icone anche loro no-cache dal giro 14 (2.1.2: icone vuote per chi
// tornava con i font vecchi in cache); intestazioni di sicurezza su "**".
// Se fallisce: vedere "headers" in firebase.json.

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  final hosting = (jsonDecode(File('firebase.json').readAsStringSync())
      as Map<String, dynamic>)['hosting'] as Map<String, dynamic>;
  final rules = (hosting['headers'] as List).cast<Map<String, dynamic>>();

  Map<String, String> headersFor(String source) {
    final rule = rules.firstWhere((r) => r['source'] == source);
    return {
      for (final h in (rule['headers'] as List).cast<Map<String, dynamic>>())
        h['key'] as String: h['value'] as String,
    };
  }

  test('pagina principale, percorsi e codice: sempre ricontrollati', () {
    expect(headersFor('/')['Cache-Control'], 'no-cache');
    expect(headersFor('**/!(*.*)')['Cache-Control'], 'no-cache');
    const code = '**/*.@(html|js|mjs|json|wasm)';
    expect(headersFor(code)['Cache-Control'], 'no-cache');
  });

  test('immagini, font e icone: ricontrollati a ogni apertura (giro 14)', () {
    final assets = rules.firstWhere(
        (r) => (r['source'] as String).contains('woff2'))['source'] as String;
    for (final ext in ['png', 'webp', 'svg', 'ico', 'ttf', 'woff2']) {
      expect(assets, contains(ext), reason: ext);
    }
    expect(headersFor(assets)['Cache-Control'], 'no-cache');
  });

  test('intestazioni di sicurezza restano su tutto il sito', () {
    final all = headersFor('**');
    expect(all['X-Content-Type-Options'], 'nosniff');
    expect(all['Referrer-Policy'], 'strict-origin-when-cross-origin');
    expect(all.containsKey('Content-Security-Policy-Report-Only'), isTrue);
    expect(all.containsKey('Cache-Control'), isFalse);
  });
}
