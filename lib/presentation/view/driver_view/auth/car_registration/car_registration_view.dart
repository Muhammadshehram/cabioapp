import 'package:flutter/material.dart';

import '../../../../elements/app_button.dart';
import '../../../../elements/custom_appbar.dart';
import '../number_verification/number_verification_view.dart';
import 'layout/body.dart';

class CarRegistrationView extends StatelessWidget {
  const CarRegistrationView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context),
      body: CarRegistrationBody(),
    );
  }
}
