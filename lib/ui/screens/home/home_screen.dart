import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:blabla/data/repositories/ride/ride_repository.dart';
import 'package:blabla/ui/states/ride_preference_state.dart';
import 'package:blabla/ui/screens/home/view_model/home_model.dart';
import 'package:blabla/ui/screens/home/widgets/home_content.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeModel? homeModel;

  @override
  void initState() {
    super.initState();
    final ridePreferenceState = context.read<RidePreferenceState>();
    homeModel = HomeModel(ridePreferenceState: ridePreferenceState);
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
    return HomeContent(homeModel: homeModel!);
  }
}
