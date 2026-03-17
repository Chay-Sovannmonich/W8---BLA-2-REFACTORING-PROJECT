import 'package:nested/nested.dart';
import 'package:provider/provider.dart';
import 'main_common.dart';
import 'data/repositories/location/location_repository.dart';
import 'data/repositories/location/location_repository_mock.dart';
import 'data/repositories/ride/ride_repository.dart';
import 'data/repositories/ride/ride_repository_mock.dart';
import 'data/repositories/ride_preference/ride_preference_repository.dart';
import 'data/repositories/ride_preference/ride_preference_repository_mock.dart';
import 'ui/states/ride_preference_state.dart';

List<SingleChildWidget> get devProviders {
  final RidePreferenceRepository ridePreferenceRepository =
      RidePreferenceRepositoryMock();
  return [
    Provider<LocationRepository>(create: (_) => LocationRepositoryMock()),
    Provider<RideRepository>(create: (_) => RideRepositoryMock()),
    Provider<RidePreferenceRepository>(
      create: (_) => RidePreferenceRepositoryMock(),
    ),
    ChangeNotifierProvider<RidePreferenceState>(
      create: (_) => RidePreferenceState(
        ridePreferenceRepository: ridePreferenceRepository,
      ),
    ),
  ];
}

void main() {
  mainCommon(devProviders);
}
