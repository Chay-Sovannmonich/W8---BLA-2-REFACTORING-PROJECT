import '../../dummy_data.dart';
import 'location_repository.dart';
import '../../../model/ride/locations.dart';

class LocationRepositoryMock extends LocationRepository {
  @override
  List<Location> getLocations() {
    return fakeLocations;
  }
}
