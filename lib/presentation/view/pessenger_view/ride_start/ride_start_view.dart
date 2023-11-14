import 'package:flutter/material.dart';

import '../../../elements/custom_appbar.dart';
import 'layout/body.dart';

class RideStartView extends StatelessWidget {
  final String rideID;

  const RideStartView({super.key, required this.rideID});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: customAppBar(context),
      body: RideStartBody(
        rideID: rideID,
      ),
    );
  }
}
