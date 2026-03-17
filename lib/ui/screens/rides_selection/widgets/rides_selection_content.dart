import 'package:flutter/material.dart';
import '../../../../model/ride/ride.dart';
import '../../../../model/ride_pref/ride_pref.dart';
import '../../../../utils/animations_util.dart';
import '../../../theme/theme.dart';
import '../view_model/ride_preference_model.dart';
import '../widgets/rides_selection_header.dart';
import '../widgets/rides_selection_tile.dart';
import '../widgets/ride_preference_modal.dart';

class RidesSelectionContent extends StatelessWidget {
  final RideSelectionModel ridesSelectionModel;

  const RidesSelectionContent({super.key, required this.ridesSelectionModel});

  void onBackTap(BuildContext context) {
    Navigator.pop(context);
  }

  void onFilterPressed() {
    // TODO
  }

  void onRideSelected(Ride ride) {
    // Later
  }

  void onPreferencePressed(BuildContext context) async {
    RidePreference? newPreference = await Navigator.of(context)
        .push<RidePreference>(
          AnimationUtils.createRightToLeftRoute(
            RidePreferenceModal(
              initialPreference: ridesSelectionModel.currentPreference,
            ),
          ),
        );
    if (newPreference != null) {
      ridesSelectionModel.selectPreference(newPreference);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(
          left: BlaSpacings.m,
          right: BlaSpacings.m,
          top: BlaSpacings.s,
        ),
        child: Column(
          children: [
            RideSelectionHeader(
              ridePreference: ridesSelectionModel.currentPreference!,
              onBackPressed: () => onBackTap(context),
              onFilterPressed: onFilterPressed,
              onPreferencePressed: () => onPreferencePressed(context),
            ),
            SizedBox(height: 100),
            Expanded(
              child: ListView.builder(
                itemCount: ridesSelectionModel.matchingRides.length,
                itemBuilder: (ctx, index) => RideSelectionTile(
                  ride: ridesSelectionModel.matchingRides[index],
                  onPressed: () =>
                      onRideSelected(ridesSelectionModel.matchingRides[index]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
