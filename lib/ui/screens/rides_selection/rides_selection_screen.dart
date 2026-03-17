import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:blabla/data/repositories/ride/ride_repository.dart';
import 'package:blabla/ui/states/ride_preference_state.dart';
import './widgets/rides_selection_content.dart';
import './view_model/ride_preference_model.dart';

class RidesSelectionScreen extends StatefulWidget {
  const RidesSelectionScreen({super.key});

  @override
  State<RidesSelectionScreen> createState() => _RidesSelectionScreenState();
}

class _RidesSelectionScreenState extends State<RidesSelectionScreen> {
  RideSelectionModel? ridesSelectionModel;

  @override
  void initState() {
    super.initState();
    final ridePreferenceState = context.read<RidePreferenceState>();
    final rideRepository = context.read<RideRepository>();
    ridesSelectionModel = RideSelectionModel(
      ridePreferenceState: ridePreferenceState,
      rideRepository: rideRepository,
    );
    ridesSelectionModel!.addListener(onModelUpdated);
  }

  @override
  void dispose() {
    ridesSelectionModel?.removeListener(onModelUpdated);
    ridesSelectionModel?.dispose();
    super.dispose();
  }

  void onModelUpdated() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return RidesSelectionContent(ridesSelectionModel: ridesSelectionModel!);
  }
}
