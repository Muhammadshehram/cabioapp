import 'package:easy_localization/easy_localization.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:launch_review/launch_review.dart';
import 'package:provider/provider.dart';
import 'package:riding_app/application/user_provider.dart';
import 'package:riding_app/presentation/elements/change_language_dialog.dart';
import 'package:riding_app/presentation/view/delete_account.dart';
import 'package:riding_app/presentation/view/delete_account_details.dart';
import 'package:riding_app/presentation/view/driver_view/auth/log_in/log_in_view.dart';
import 'package:riding_app/presentation/view/driver_view/auth/update_profile/update_profile.dart';
import 'package:riding_app/presentation/view/driver_view/auth/vehicle_details/layout/body.dart';
import 'package:riding_app/presentation/view/driver_view/auth/vehicle_details/vehicle_details_view.dart';
import 'package:riding_app/presentation/view/privacy_policy_screen.dart';
import 'package:riding_app/presentation/view/terms_condition_view.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../configuration/frontend_configs.dart';
import '../../../elements/custom_text.dart';
import '../../help_desk_view.dart';
import '../history/history_view.dart';

class DrawerView extends StatelessWidget {
  const DrawerView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var user = Provider.of<UserProvider>(context);
    return SizedBox(
      width: 240,
      child: Drawer(
        backgroundColor: Colors.white,
        child: ListView(
          // Important: Remove any padding from the ListView.
          padding: EdgeInsets.zero,
          children: [
            SizedBox(
              height: context.locale.languageCode == "ur" ? 275 : 250,
              child: DrawerHeader(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                  ),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: CachedNetworkImage(
                          imageUrl: user.getRiderDetails()!.image.toString(),
                          height: 62,
                          width: 62,
                          memCacheHeight: 500,
                          memCacheWidth: 500,
                          fit: BoxFit.cover,
                          progressIndicatorBuilder:
                              (context, url, downloadProgress) => Image.asset(
                            'assets/images/ph.jpg',
                            height: 62,
                            width: 62,
                            fit: BoxFit.cover,
                          ),
                          errorWidget: (context, url, error) => Image.asset(
                            'assets/images/ph.jpg',
                            height: 62,
                            width: 62,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      CustomText(
                        text: user.getRiderDetails()!.name.toString(),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      CustomText(
                        text: user.getRiderDetails()!.phoneNumber.toString(),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      CustomText(
                        text: "CNIC: ".tr() +
                            user.getRiderDetails()!.cnic.toString(),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      CustomText(
                        text: "City: ".tr() +
                            user.getRiderDetails()!.cityName.toString(),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  )),
            ),
            SizedBox(
              height: 40,
              child: ListTile(
                minLeadingWidth: 2,
                leading: SvgPicture.asset(
                  "assets/svg/home_icon.svg",
                  height: 20,
                  width: 20,
                ),
                title: CustomText(
                  text: 'Home'.tr(),
                  color: FrontendConfigs.kIconColor,
                ),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ),
            SizedBox(
              height: 40,
              child: ListTile(
                minLeadingWidth: 2,
                leading: SvgPicture.asset(
                  "assets/svg/person_icon.svg",
                  height: 18,
                  width: 18,
                ),
                title: CustomText(
                  text: 'Update Profile'.tr(),
                  color: FrontendConfigs.kIconColor,
                ),
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              const UpdateDriverProfileView()));
                },
              ),
            ),
            SizedBox(
              height: 40,
              child: ListTile(
                minLeadingWidth: 2,
                leading: SvgPicture.asset(
                  "assets/svg/car_icon.svg",
                  height: 18,
                  color: Color(0xff9B9B9B),
                  width: 18,
                ),
                title: CustomText(
                  text: 'Vehicle Details'.tr(),
                  color: FrontendConfigs.kIconColor,
                ),
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const VehicleDetailsView()));
                },
              ),
            ),
            SizedBox(
              height: 40,
              child: ListTile(
                minLeadingWidth: 2,
                leading: SvgPicture.asset(
                  "assets/svg/trip_history.svg",
                  color: FrontendConfigs.kIconColor,
                  height: 20,
                  width: 20,
                ),
                title: CustomText(
                  text: 'Trip History'.tr(),
                  color: FrontendConfigs.kIconColor,
                ),
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const HistoryView()));
                },
              ),
            ),
            SizedBox(
              height: 40,
              child: ListTile(
                minLeadingWidth: 2,
                leading: SvgPicture.asset(
                  "assets/svg/language.svg",
                  color: FrontendConfigs.kIconColor,
                  height: 20,
                  width: 20,
                ),
                title: CustomText(
                  text: 'Language'.tr(),
                  color: FrontendConfigs.kIconColor,
                ),
                onTap: () {
                  // Navigator.pop(context);
                  showChangeLanguageDialog(context);
                },
              ),
            ),
            SizedBox(
              height: 40,
              child: ListTile(
                minLeadingWidth: 2,
                leading: SvgPicture.asset(
                  "assets/svg/privacy.svg",
                  color: FrontendConfigs.kIconColor,
                  height: 20,
                  width: 20,
                ),
                title: CustomText(
                  text: 'Help Desk'.tr(),
                  color: FrontendConfigs.kIconColor,
                ),
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => ContactUsView()));
                },
              ),
            ),
            SizedBox(
              height: 40,
              child: ListTile(
                minLeadingWidth: 2,
                leading: SvgPicture.asset(
                  "assets/svg/privacy.svg",
                  color: FrontendConfigs.kIconColor,
                  height: 20,
                  width: 20,
                ),
                title: CustomText(
                  text: 'Privacy Policy'.tr(),
                  color: FrontendConfigs.kIconColor,
                ),
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => PrivacyPolicyView()));
                },
              ),
            ),
            SizedBox(
              height: 40,
              child: ListTile(
                minLeadingWidth: 2,
                leading: SvgPicture.asset(
                  "assets/svg/privacy.svg",
                  color: FrontendConfigs.kIconColor,
                  height: 20,
                  width: 20,
                ),
                title: CustomText(
                  text: 'Terms and Conditions'.tr(),
                  color: FrontendConfigs.kIconColor,
                ),
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => TermsAndCondition()));
                },
              ),
            ),
            SizedBox(
              height: 40,
              child: ListTile(
                minLeadingWidth: 2,
                leading: SvgPicture.asset(
                  "assets/svg/privacy.svg",
                  color: FrontendConfigs.kIconColor,
                  height: 20,
                  width: 20,
                ),
                title: CustomText(
                  text: 'Rate our App'.tr(),
                  color: FrontendConfigs.kIconColor,
                ),
                onTap: () {
                  LaunchReview.launch();
                },
              ),
            ),
            SizedBox(
              height: 40,
              child: ListTile(
                minLeadingWidth: 2,
                leading: SvgPicture.asset(
                  "assets/svg/help_center.svg",
                  color: FrontendConfigs.kIconColor,
                  height: 20,
                  width: 20,
                ),
                title: CustomText(
                  text: 'Help Center'.tr(),
                  color: FrontendConfigs.kIconColor,
                ),
                onTap: () {
                  _launchUrl('mailto:okabriders@gmail.com');
                },
              ),
            ),
            SizedBox(
              height: 40,
              child: ListTile(
                minLeadingWidth: 2,
                leading: SvgPicture.asset(
                  "assets/svg/help_center.svg",
                  color: FrontendConfigs.kIconColor,
                  height: 20,
                  width: 20,
                ),
                title: CustomText(
                  text: 'Delete Account'.tr(),
                  color: FrontendConfigs.kIconColor,
                ),
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => DeleteAccountViewDetails()));
                },
              ),
            ),
            SizedBox(
              height: 40,
              child: ListTile(
                minLeadingWidth: 2,
                leading: SvgPicture.asset(
                  "assets/svg/exit.svg",
                  color: Colors.red,
                  height: 20,
                  width: 20,
                ),
                title: CustomText(
                  text: 'Log out'.tr(),
                  color: Colors.red,
                ),
                onTap: () {
                  SharedPreferences.getInstance().then((value) {
                    value.clear();
                    Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                            builder: (context) => DriverLogInView(
                                  showBackButton: false,
                                )),
                        (route) => false);
                  });
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  void _launchUrl(String mail) async {
    if (!await launchUrl(Uri.parse(mail))) throw 'Could not launch $mail';
  }
}
