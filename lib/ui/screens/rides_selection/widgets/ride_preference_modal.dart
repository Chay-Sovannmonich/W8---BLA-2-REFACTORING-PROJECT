import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:blabla/data/repositories/location/location_repository.dart';
import 'package:blabla/ui/states/ride_preference_state.dart';
import 'package:blabla/ui/widgets/pickers/ride_preference/bla_ride_preference_picker.dart';
import '../../../../model/ride_pref/ride_pref.dart';
import '../../../theme/theme.dart';
import '../../../widgets/buttons/bla_icon_button.dart';

class RidePreferenceModal extends StatefulWidget {
  const RidePreferenceModal({super.key, required this.initialPreference});

  final RidePreference? initialPreference;

  @override
  State<RidePreferenceModal> createState() => _RidePreferenceModalState();
}

class _RidePreferenceModalState extends State<RidePreferenceModal> {
  void onBackSelected() {
    Navigator.of(context).pop();
  }

  void onRidePreferenceSelected(RidePreference newPreference) {
    Navigator.of(context).pop<RidePreference>(newPreference);
  }

  @override
  Widget build(BuildContext context) {
    final locationRepository = context.read<LocationRepository>();
    final ridePreferenceState = context.read<RidePreferenceState>();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(
          left: BlaSpacings.m,
          right: BlaSpacings.m,
          top: BlaSpacings.s,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BlaIconButton(onPressed: onBackSelected, icon: Icons.close),
            SizedBox(height: BlaSpacings.m),
            Text(
              "Edit your search",
              style: BlaTextStyles.title.copyWith(color: BlaColors.textNormal),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: BlaRidePreferencePicker(
                  initRidePreference: widget.initialPreference,
                  onRidePreferenceSelected: onRidePreferenceSelected,
                  locationRepository: locationRepository,
                  ridePreferenceState: ridePreferenceState,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
