import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../elements/app_button.dart';
import '../../../elements/custom_appbar.dart';
import 'layout/body.dart';

class CancelRideView extends StatelessWidget {
  final String rideID;
  final String riderID;
  final bool isRider;

  const CancelRideView(
      {Key? key,
      required this.rideID,
      required this.riderID,
      this.isRider = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context, showText: true, text: 'Cancel Ride'.tr()),
      body: CancelRideBody(rideID: rideID, riderID: riderID, isRider: isRider),
    );
  }
}
