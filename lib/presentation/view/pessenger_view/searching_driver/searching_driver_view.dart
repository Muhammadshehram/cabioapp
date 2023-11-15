import 'package:flutter/material.dart';
import 'package:riding_app/presentation/view/pessenger_view/cancel_ride/cancel_ride_view.dart';
import '../../../elements/custom_appbar.dart';
import 'layout/body.dart';

class SearchingDriverView extends StatelessWidget {
  final String rideID;

  const SearchingDriverView({super.key, required this.rideID});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => CancelRideView(rideID: rideID)));
        return Future.value(true);
      },
      child: Scaffold(
        extendBodyBehindAppBar: true,

        body: SearchingDrivingBody(
          rideID: rideID,
        ),
      ),
    );
  }
}
