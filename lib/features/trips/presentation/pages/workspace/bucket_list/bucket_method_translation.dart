// Parte di trip_bucket_list_page.dart: i testi della bucket list. Dalla
// 1.93.0 (COERENZA E3) stanno tutti in lib/l10n (_l.bucket...).

// ignore_for_file: invalid_use_of_protected_member
part of 'trip_bucket_list_page.dart';

extension _BucketMethodTranslation on _TripBucketListPageState {
  /// Texts of the bucket list in the app language (lib/l10n).
  AppLocalizations get _l => AppLocalizations.of(context)!;
}
