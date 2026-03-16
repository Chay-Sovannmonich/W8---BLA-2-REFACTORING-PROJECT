import '../../../model/ride_pref/ride_pref.dart';

abstract class RidePreferenceRepository {
  List<RidePreference> getRidePreferenceHistory();

  void addRidePreference(RidePreference preference);
}
