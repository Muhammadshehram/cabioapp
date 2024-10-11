import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../../configuration/frontend_configs.dart';
import '../../../../elements/custom_appbar.dart';
import '../../../driver_view/auth/sign_up/sign_up_view.dart';
import 'layout/body.dart';

class DriverLogInView extends StatelessWidget {
  DriverLogInView({Key? key, this.showBackButton = true})
      : super(key: key);

  bool showBackButton;

  @override
  Widget build(BuildContext context) {
    return !showBackButton
        ? WillPopScope(
            onWillPop: () => Future.value(false),
            child: Scaffold(
              appBar: customAppBar(
                context,
                showBackButton: false
              ),
              body: DriverLogInBody(),
              bottomNavigationBar: Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const SignUpView()));
                      },
                      child: RichText(
                          text: TextSpan(
                              text: "Don’t have an account? ".tr(),
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 16),
                              children: [
                            TextSpan(
                              text: " Sign up.".tr(),
                              style: TextStyle(
                                  color: FrontendConfigs.kPrimaryColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16),
                            )
                          ])),
                    )
                  ],
                ),
              ),
            ),
          )
        : Scaffold(
            appBar: customAppBar(
              context,
            ),
            body: DriverLogInBody(),
            bottomNavigationBar: Padding(
              padding: const EdgeInsets.only(bottom: 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const SignUpView()));
                    },
                    child: RichText(
                        text: TextSpan(
                            text: "Don’t have an account? ".tr(),
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                                fontSize: 16),
                            children: [
                          TextSpan(
                            text: " Sign up.".tr(),
                            style: TextStyle(
                                color: FrontendConfigs.kPrimaryColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 16),
                          )
                        ])),
                  )
                ],
              ),
            ),
          );
  }
}
