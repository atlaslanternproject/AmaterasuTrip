// Email nascosta nel Profilo (quinto giro, blocco B): si vede solo la prima
// lettera e il dominio, "n••••@gmail.com". Il dato salvato non cambia.

/// "n••••@gmail.com"; "—" when there is no email.
String profileMaskedEmail(String? email) {
  final value = email?.trim() ?? '';
  final at = value.indexOf('@');
  if (value.isEmpty) return '—';
  if (at <= 0) return '••••';
  return '${value[0]}••••${value.substring(at)}';
}
