import 'package:flutter/material.dart';
import 'package:blabla/data/repositories/ride/ride_repository.dart';
import 'package:blabla/ui/states/ride_preference_state.dart';
import 'package:blabla/model/ride/ride.dart';
import '../../../../model/ride_pref/ride_pref.dart';

class RideSelectionModel extends ChangeNotifier {
  final RidePreferenceState ridePreferenceState;
  final RideRepository rideRepository;

  RideSelectionModel({
    required this.ridePreferenceState,
    required this.rideRepository,
  }) {
    ridePreferenceState.addListener(onRidePreferenceStateChanged);
  }

  void onRidePreferenceStateChanged() {
    notifyListeners();
  }

  RidePreference? get currentPreference =>
      ridePreferenceState.currentPreference;

  List<Ride> get matchingRides {
    if (currentPreference == null) return [];
    return rideRepository
        .getRides()
        .where(
          (ride) =>
              ride.departureLocation == currentPreference!.departure &&
              ride.arrivalLocation == currentPreference!.arrival &&
              ride.availableSeats >= currentPreference!.requestedSeats,
        )
        .toList();
  }

  void selectPreference(RidePreference preference) {
    ridePreferenceState.selectPreference(preference);
  }

  @override
  void dispose() {
    ridePreferenceState.removeListener(onRidePreferenceStateChanged);
    super.dispose();
  }
}
