// Aiuto comune dei test guardiani: legge i file Dart scritti da noi in lib/
// (esclusi quelli generati) e raccoglie le righe che violano una regola,
// saltando i file nell'elenco delle eccezioni.

import 'dart:io';

/// A Dart file of lib/ written by us, with its path in `/` form.
class GuardianFile {
  GuardianFile(this.path, this.source);
  final String path;
  final String source;
  List<String> get lines => source.split('\n');
}

bool _generated(String path) =>
    path.startsWith('lib/l10n/') || path == 'lib/firebase_options.dart';

/// Every non-generated Dart file of lib/.
List<GuardianFile> guardianFiles() {
  final files = <GuardianFile>[];
  for (final f in Directory(
    'lib',
  ).listSync(recursive: true).whereType<File>()) {
    final path = f.path.replaceAll('\\', '/');
    if (!path.endsWith('.dart') || _generated(path)) continue;
    files.add(GuardianFile(path, f.readAsStringSync()));
  }
  files.sort((a, b) => a.path.compareTo(b.path));
  return files;
}

/// Files (not in [exceptions] and not under [allowedPrefixes]) where
/// [violates] is true. Also returns exceptions that are already clean, so the
/// list shrinks as files get fixed.
({List<String> offenders, List<String> cleanExceptions}) guardianCheck(
  bool Function(GuardianFile file) violates, {
  required List<String> exceptions,
  List<String> allowedPrefixes = const [],
}) {
  final offenders = <String>[];
  final dirty = <String>{};
  for (final file in guardianFiles()) {
    if (allowedPrefixes.any(file.path.startsWith)) continue;
    if (!violates(file)) continue;
    if (exceptions.contains(file.path)) {
      dirty.add(file.path);
    } else {
      offenders.add(file.path);
    }
  }
  final clean = exceptions.where((e) => !dirty.contains(e)).toList();
  return (offenders: offenders, cleanExceptions: clean);
}
