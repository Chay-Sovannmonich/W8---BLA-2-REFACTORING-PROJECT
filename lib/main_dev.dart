import 'package:flutter/material.dart';
import 'main.dart';
import 'data/repositories/location/location_repository_mock.dart';
import 'data/repositories/ride/ride_repository_mock.dart';
import 'data/repositories/ride_preference/ride_preference_repository_mock.dart';
import 'ui/states/ride_preference_state.dart';

void main() {
  final ridePreferenceRepository = RidePreferenceRepositoryMock();

  runApp(
    BlaBlaApp(
      locationRepository: LocationRepositoryMock(),
      rideRepository: RideRepositoryMock(),
      ridePreferenceRepository: ridePreferenceRepository,
      ridePreferenceState: RidePreferenceState(
        ridePreferenceRepository: ridePreferenceRepository,
      ),
    ),
  );
}
