import 'package:flutter/material.dart';
import '../../../elements/custom_appbar.dart';
import 'layout/body.dart';

class SearchingDriverView extends StatelessWidget {
  final String rideID;

  const SearchingDriverView({super.key, required this.rideID});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: customAppBar(context, text: "Select your Car", showText: true),
      body: SearchingDrivingBody(
        rideID: rideID,
      ),
    );
  }
}
