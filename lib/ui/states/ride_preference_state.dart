import 'package:flutter/material.dart';
import '../../data/repositories/ride_preference/ride_preference_repository.dart';
import '../../model/ride_pref/ride_pref.dart';

class RidePreferenceState extends ChangeNotifier {
  final RidePreferenceRepository ridePreferenceRepository;
  RidePreference? currentPreference;
  List<RidePreference> preferenceHistory = [];
  final maxAllowSeats = 8;

  RidePreferenceState({required this.ridePreferenceRepository}) {
    preferenceHistory = ridePreferenceRepository.getRidePreferenceHistory();
  }

  void selectPreference(RidePreference preference) {
    if (preference == currentPreference) return;
    currentPreference = preference;
    ridePreferenceRepository.addRidePreference(preference);
    preferenceHistory = ridePreferenceRepository.getRidePreferenceHistory();

    notifyListeners();
  }
}
