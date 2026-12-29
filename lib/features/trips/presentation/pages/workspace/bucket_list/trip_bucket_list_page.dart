// Pagina Bucket List del viaggio: attività condivise, voti, filtri,
// ricerca e richieste di cancellazione. Il codice è diviso in file "part".

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_action_row.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_new_dialog.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_status_pill.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:amaterasutrip/features/trips/bucket_list/data/bucket_deletion_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:amaterasutrip/features/trips/bucket_list/models/bucket_deletion_request.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/trip_can_gate.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_page_menu.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_choice_sheet.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_voto.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_detail.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_detail_actions.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_info_panel.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/destination/models/trip_destination.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/destination/services/destination_places_service.dart';

import 'package:amaterasutrip/features/trips/bucket_list/data/bucket_activity_repository.dart';
import 'package:amaterasutrip/features/trips/bucket_list/data/bucket_vote_repository.dart';
import 'package:amaterasutrip/features/trips/bucket_list/models/bucket_item_type.dart';
import 'package:amaterasutrip/features/trips/bucket_list/models/bucket_list_item.dart';
import 'package:amaterasutrip/features/trips/bucket_list/models/bucket_priority.dart';
import 'package:amaterasutrip/features/trips/bucket_list/presentation/widgets/bucket_place_photo.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/core/links/amaterasu_web_link.dart';
import 'package:amaterasutrip/core/widgets/filters/amaterasu_filter_icon_button.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_add_element.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_add_button.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_chip.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_entry.dart';
import 'package:amaterasutrip/features/trips/sections/bucket/trip_bucket_status.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_info.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_list_row.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_tones.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_surfaces.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_veils.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_dialog_frame.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_stepper.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
// Settimo giro, blocco A: the page with the common kit.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_sources.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_add_button.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_list_page.dart';
import 'package:amaterasutrip/features/trips/bucket_list/presentation/widgets/bucket_card_v2.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_view.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_empty.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_header.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_quick_actions.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_toolbar.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_unsaved_guard.dart';

part 'bucket_activity_editor_part.dart';
part 'bucket_new_idea_steps_part.dart';
part 'bucket_activity_delete_request_part.dart';
part 'bucket_deletion_review_part.dart';
part 'bucket_activity_card_part.dart';
part 'bucket_category_labels_part.dart';

part 'bucket_method_translation.dart';
part 'bucket_method_refresh.dart';
part 'bucket_method_load_more.dart';
part 'bucket_method_load_categories.dart';
part 'bucket_method_category_key.dart';
part 'bucket_method_register_category.dart';
part 'bucket_method_priority.dart';
part 'bucket_method_average.dart';
part 'bucket_method_visible_items.dart';
part 'bucket_summary_line.dart';
part 'bucket_method_save_activity.dart';
part 'bucket_method_vote.dart';
part 'bucket_method_page_view.dart';
part 'bucket_total_count.dart';
part 'bucket_method_preferences.dart';
part 'bucket_focus_part.dart';
part 'bucket_itinerary_new_part.dart';
part 'bucket_info_panel_part.dart';
part 'bucket_v2_page_part.dart';
part 'bucket_v2_filters_part.dart';
part 'bucket_v2_card_part.dart';
part 'bucket_v2_panel_part.dart';

class TripBucketListPage extends StatefulWidget {
  const TripBucketListPage({
    super.key,
    required this.tripId,
    this.focusId,
    this.newForItinerary = false,
  });

  final String tripId;

  /// Activity to reach and highlight (from the Map, ?focus=).
  final String? focusId;

  /// "Nuovo" from the itinerary "+" (?new=itinerary, 1.106.0): opens the
  /// editor, then adds the new activity to the itinerary.
  final bool newForItinerary;

  @override
  State<TripBucketListPage> createState() => _TripBucketListPageState();
}

class _TripBucketListPageState extends State<TripBucketListPage> {
  late final BucketActivityRepository _activities;
  late final BucketVoteRepository _votes;
  final DestinationPlacesService _places = const DestinationPlacesService();

  final List<BucketListItem> _items = [];
  late String? _focusId = widget.focusId;

  /// Activity just created when the editor opened from the itinerary.
  String? _createdForItinerary;
  bool _focusShown = false;

  /// Activity in the info panel (giro 2); null: the first one.
  String? _bucketPicked;
  final _focusKey = GlobalKey();
  String? _bucketOwnerUid;
  Future<List<_BucketPendingGroup>> _pendingDeletionFuture = Future.value([]);
  final Map<String, Map<String, BucketPriority>> _itemVotes = {};
  final Set<String> _pendingVoteIds = {};
  final List<String> _categories = [];
  String _viewMode = 'cards';
  String _sortMode = 'priority';
  bool _sortAscending = false;
  String _filterCity = '';
  String _filterCategory = '';
  String _filterPriority = '';
  String _filterVoting = '';
  String _filterMine = '';
  String _filterSearch = '';
  bool _searchLoading = false;

  /// The search field under the header is open (settimo giro, blocco A).
  bool _bucketSearchOpen = false;

  DocumentSnapshot<Map<String, dynamic>>? _cursor;

  List<String> _members = [];
  late Future<int> _totalCountFuture;
  bool _loading = true;
  bool _busy = false;
  bool _hasMore = false;
  String? _error;

  @override
  void initState() {
    super.initState();

    final firestore = FirebaseFirestore.instance;
    final auth = FirebaseAuth.instance;

    _activities = BucketActivityRepository(firestore, auth);
    _votes = BucketVoteRepository(firestore, auth);

    _loadBucketPreferences();
    _totalCountFuture = _readBucketTotal();
    _refresh();
    if (widget.newForItinerary) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _openNewForItinerary(),
      );
    }
  }

  @override
  Widget build(BuildContext context) => amaterasuModuliAllineatiEnabled
      ? _renderBucketPageV2(context)
      : _renderBucketPage(context);
}
