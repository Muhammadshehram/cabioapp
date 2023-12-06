import 'package:flutter/material.dart';
import '../../../../../configuration/frontend_configs.dart';
import '../../../../elements/custom_appbar.dart';
import 'layout/body.dart';

class UpdateDriverProfileView extends StatelessWidget {
  const UpdateDriverProfileView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(
        context,
      ),
      body: UpdateDriverProfileViewBody(),
    );
  }
}
