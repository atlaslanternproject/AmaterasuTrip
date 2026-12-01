// Parte di trip_bucket_list_page.dart: nomi delle categorie di attività.

part of 'trip_bucket_list_page.dart';

extension _BucketCategoryLabels on _TripBucketListPageState {
  String _typeLabel(BucketItemType value) {
    switch (value) {
      case BucketItemType.attraction:
        return _l.bucketAttraction;
      case BucketItemType.area:
        return _l.bucketArea;
      case BucketItemType.city:
        return _l.bucketCity;
      case BucketItemType.experience:
        return _l.bucketExperience;
      case BucketItemType.event:
        return _l.bucketEvent;
      case BucketItemType.other:
        return _l.bucketOther;
    }
  }
}
