import 'package:flutter/material.dart';
import 'package:blabla/data/repositories/location/location_repository.dart';
import 'package:blabla/ui/states/ride_preference_state.dart';
import 'package:blabla/ui/screens/home/view_model/home_model.dart';
import 'package:blabla/ui/screens/home/widgets/home_content.dart';

class HomeScreen extends StatefulWidget {
  final RidePreferenceState ridePreferenceState;
  final LocationRepository locationRepository;

  const HomeScreen({
    super.key,
    required this.ridePreferenceState,
    required this.locationRepository,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeModel? homeModel;

  @override
  void initState() {
    super.initState();
    homeModel = HomeModel(ridePreferenceState: widget.ridePreferenceState);
    homeModel!.addListener(onModelUpdated);
  }

  @override
  void dispose() {
    homeModel?.removeListener(onModelUpdated);
    homeModel?.dispose();
    super.dispose();
  }

  void onModelUpdated() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return HomeContent(
      homeModel: homeModel!,
      locationRepository: widget.locationRepository,
    );
  }
}
