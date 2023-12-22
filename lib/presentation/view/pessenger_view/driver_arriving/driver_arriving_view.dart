import 'package:flutter/material.dart';
import '../../../elements/custom_appbar.dart';
import '../cancel_ride/cancel_ride_view.dart';
import 'layout/body.dart';

class DriverArrivingView extends StatelessWidget {
  final String rideID;

  const DriverArrivingView({Key? key, required this.rideID}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DriverArrivingBody(rideID: rideID);
  }
}
