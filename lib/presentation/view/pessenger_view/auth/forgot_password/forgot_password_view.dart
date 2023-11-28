import 'package:flutter/material.dart';

import '../../../../../configuration/frontend_configs.dart';
import '../../../../elements/custom_appbar.dart';
import '../../../driver_view/auth/sign_up/sign_up_view.dart';
import 'layout/body.dart';

class DriverForgotPasswordView extends StatelessWidget {
  const DriverForgotPasswordView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(
        context,
      ),
      body: ForgotPasswordViewBody(),
    );
  }
}
