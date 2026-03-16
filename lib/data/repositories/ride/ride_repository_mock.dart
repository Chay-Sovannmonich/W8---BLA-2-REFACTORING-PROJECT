import '../../dummy_data.dart';
import 'ride_repository.dart';
import '../../../model/ride/ride.dart';

class RideRepositoryMock extends RideRepository {
  @override
  List<Ride> getRides() {
    return fakeRides;
  }
}
