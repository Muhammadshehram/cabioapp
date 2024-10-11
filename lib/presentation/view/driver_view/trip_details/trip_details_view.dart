import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';


import '../../../elements/custom_appbar.dart';
import 'layout/body.dart';

class TripDetailsView extends StatelessWidget {
  const TripDetailsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:customAppBar(context,showText:true,text:'Trip Detail'.tr()),
      body:TripDetailsBody(),
    );
  }
}
