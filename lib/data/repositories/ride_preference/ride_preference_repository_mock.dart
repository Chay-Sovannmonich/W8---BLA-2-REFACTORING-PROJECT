import '../../dummy_data.dart';
import 'ride_preference_repository.dart';
import '../../../model/ride_pref/ride_pref.dart';

class RidePreferenceRepositoryMock extends RidePreferenceRepository {
  List<RidePreference> history = List.from(fakeRidePrefs);

  @override
  List<RidePreference> getRidePreferenceHistory() {
    return history;
  }

  @override
  void addRidePreference(RidePreference preference) {
    history.add(preference);
  }
}
