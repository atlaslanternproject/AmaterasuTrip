// Vista scelta (Card, Elenco, Dettagli) di una sezione, ricordata per
// utente e viaggio. Spostata senza cambiamenti da trip_section_toolbar.dart.

import 'package:flutter/material.dart';

import '../data/trip_section_view_preferences.dart';
import '../models/trip_section_view.dart';

/// Loads and saves the chosen view of [section] for this user and trip.
mixin TripSectionViewMemory<W extends StatefulWidget> on State<W> {
  TripSectionView view = TripSectionView.cards;

  String get viewSection;
  String get viewTripId;
  String? get viewUid;

  @override
  void initState() {
    super.initState();
    final uid = viewUid;
    if (uid == null) return;
    TripSectionViewPreferences.load(viewSection, uid, viewTripId).then((saved) {
      if (saved != null && mounted) setState(() => view = saved);
    });
  }

  void changeView(TripSectionView value) {
    setState(() => view = value);
    final uid = viewUid;
    if (uid != null) {
      TripSectionViewPreferences.save(viewSection, uid, viewTripId, value);
    }
  }
}
