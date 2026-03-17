import 'package:flutter/material.dart';
import '../../../../ui/states/ride_preference_state.dart';
import '../../../../model/ride_pref/ride_pref.dart';

class HomeModel extends ChangeNotifier {
  final RidePreferenceState ridePreferenceState;

  HomeModel({required this.ridePreferenceState}) {
    ridePreferenceState.addListener(onStateUpdated);
  }

  void onStateUpdated() {
    notifyListeners();
  }

  RidePreference? get currentRidePreference =>
      ridePreferenceState.currentPreference;
  List<RidePreference> get preferenceHistory =>
      ridePreferenceState.preferenceHistory;

  void selectPreference(RidePreference preference) {
    ridePreferenceState.selectPreference(preference);
  }

  @override
  void dispose() {
    super.dispose();
    ridePreferenceState.removeListener(onStateUpdated);
  }
}
