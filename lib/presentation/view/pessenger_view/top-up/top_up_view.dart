import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../elements/custom_appbar.dart';
import 'layout/body.dart';

class TopUpView extends StatelessWidget {
  const TopUpView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:customAppBar(context,showText:true,text:'Top up Wallet'.tr(),),
      body: TopUpBody(),
      // bottomNavigationBar:AppButton(onPressed: () {  }, btnLabel: 'Continue'.tr(),),
    );
  }
}
