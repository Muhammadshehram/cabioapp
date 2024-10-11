import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:provider/provider.dart';
import '../../../../../../application/error_string.dart';
import '../../../../../../application/login_business_logic.dart';
import '../../../../../../configuration/enums.dart';
import '../../../../../../configuration/frontend_configs.dart';
import '../../../../../../infrastructure/services/auth.dart';
import '../../../../../elements/app_button.dart';
import '../../../../../elements/auth_field.dart';
import '../../../../../elements/custom_text.dart';
import '../../../../../elements/error_dialog.dart';
import '../../../../../elements/flush_bar.dart';
import '../../../../../elements/navigation_dialog.dart';
import '../../../../../elements/processing_widget.dart';
import '../../../bottom_nav_bar/bottom_nav_bar_view.dart';

class ForgotPasswordViewBody extends StatelessWidget {
  ForgotPasswordViewBody({Key? key}) : super(key: key);
  final TextEditingController _emailController = TextEditingController();

  LoginBusinessLogic data = LoginBusinessLogic();

  @override
  Widget build(BuildContext context) {
    var auth = Provider.of<AuthServices>(context);
    return LoadingOverlay(
      isLoading: auth.status == Status.Authenticating,
      progressIndicator: ProcessingWidget(),
      color: Colors.transparent,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Reset Password".tr(),
                  style: FrontendConfigs.kHeadingStyle,
                ),
                const SizedBox(
                  height: 30,
                ),
                CustomTextField(
                    isSecure: false,
                    controller: _emailController,
                    icon: "assets/svg/email_icon.svg",
                    text: 'Email'.tr(),
                    onTap: () {},
                    keyBoardType: TextInputType.emailAddress),
                const SizedBox(
                  height: 18,
                ),
                AppButton(
                    onPressed: () {
                      if (_emailController.text.isEmpty) {
                        getFlushBar(context, title: "Email cannot be empty.".tr());
                        return;
                      }

                      _forgotPassword(context);
                    },
                    btnLabel: "Get Reset Link".tr()),
                const SizedBox(
                  height: 30,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _forgotPassword(BuildContext context) async {
    AuthServices _services = Provider.of<AuthServices>(context, listen: false);
    await _services
        .forgotPassword(context, email: _emailController.text)
        .then((val) async {
      if (_services.status == Status.Authenticated) {
        showNavigationDialog(context,
            message:
                "An email with password reset link has been sent to your provided email.".tr(),
            buttonText: "Okay".tr(), navigation: () {
          Navigator.pop(context);
          Navigator.pop(context);
        }, secondButtonText: "", showSecondButton: false);
      } else {
        showErrorDialog(context,
            message: Provider.of<ErrorString>(context, listen: false)
                .getErrorString());
      }
    });
  }
}
