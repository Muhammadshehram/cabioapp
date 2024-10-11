import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:provider/provider.dart';
import 'package:riding_app/infrastructure/models/rider.dart';
import 'package:riding_app/infrastructure/services/rider.dart';
import 'package:riding_app/presentation/view/driver_view/auth/log_in/log_in_view.dart';
import '../../../../../../application/app_state.dart';
import '../../../../../../application/error_string.dart';
import '../../../../../../application/sign_up_business_logic.dart';
import '../../../../../../configuration/frontend_configs.dart';
import '../../../../../../infrastructure/models/city.dart';
import '../../../../../../infrastructure/services/city.dart';
import '../../../../../elements/app_button.dart';
import '../../../../../elements/auth_field.dart';
import '../../../../../elements/error_dialog.dart';
import '../../../../../elements/flush_bar.dart';
import '../../../../../elements/navigation_dialog.dart';
import '../../../../../elements/processing_widget.dart';
import '../../../../privacy_policy_screen.dart';
import '../../../../terms_condition_view.dart';
import '../../car_registration/car_registration_view.dart';
import '../../car_registration/layout/widgets/upload_file_widget.dart';

class SignUpBody extends StatefulWidget {
  SignUpBody({Key? key}) : super(key: key);

  @override
  State<SignUpBody> createState() => _SignUpBodyState();
}

class _SignUpBodyState extends State<SignUpBody> {
  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _nameController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final TextEditingController _cnicController = TextEditingController();

  File? _cnicFrontImage;
  File? _cnicBackImage;
  List<CityModel> cityList = [];

  CityModel? _selectedCity;

  getCities() async {
    _selectedCity = null;
    cityList.clear();
    setState(() {});
    await CityServices().fetchCities().then((value) {
      cityList.addAll(value);
      setState(() {});
    });
  }

  bool isLoading = false;

  @override
  void initState() {
    getCities();
    // TODO: implement initState
    super.initState();
  }

  bool isChecked = false;
  @override
  Widget build(BuildContext context) {
    SignUpBusinessLogic signUp = Provider.of<SignUpBusinessLogic>(context);
    return LoadingOverlay(
      isLoading: isLoading,
      progressIndicator: const ProcessingWidget(),
      color: Colors.transparent,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Text(
                //   "Create your \nAccount".tr(),
                //   style: FrontendConfigs.kHeadingStyle,
                // ),
                context.locale.languageCode != "en"
                    ? Text(
                        "Create your Account".tr(),
                        style: FrontendConfigs.kHeadingStyle,
                      )
                    : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Create your ".tr(),
                            style: FrontendConfigs.kHeadingStyle,
                          ),
                          Text(
                            "Account".tr(),
                            style: FrontendConfigs.kHeadingStyle,
                          )
                        ],
                      ),
                const SizedBox(
                  height: 30,
                ),
                CustomTextField(
                    isSecure: false,
                    controller: _nameController,
                    icon: "assets/svg/person_icon.svg",
                    text: 'Full Name'.tr(),
                    onTap: () {},
                    keyBoardType: TextInputType.emailAddress),
                const SizedBox(
                  height: 18,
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
                CustomTextField(
                    isSecure: false,
                    controller: _phoneNumberController,
                    isNumberField: true,
                    icon: "assets/svg/phone.svg",
                    text: 'Phone Number'.tr(),
                    onTap: () {},
                    keyBoardType: TextInputType.number),
                const SizedBox(
                  height: 18,
                ),
                CustomTextField(
                    isSecure: false,
                    controller: _cnicController,
                    isNumberField: true,
                    icon: "assets/svg/phone.svg",
                    text: 'CNIC'.tr(),
                    onTap: () {},
                    keyBoardType: TextInputType.number),
                const SizedBox(
                  height: 18,
                ),
                _getCityDropDown(),
                const SizedBox(
                  height: 18,
                ),
                InkWell(
                  onTap: () {
                    getCNICFrontImage();
                  },
                  child: UploadFileWidget(
                      btnLebal: _cnicFrontImage == null
                          ? 'Upload File'.tr()
                          : _cnicFrontImage!.path
                              .split('/')
                              .last
                              .toString()
                              .replaceAll('scaled_', ''),
                      fileName: 'Upload CNIC Front Image'.tr()),
                ),
                const SizedBox(
                  height: 18,
                ),
                InkWell(
                  onTap: () {
                    getCNICBackImage();
                  },
                  child: UploadFileWidget(
                      btnLebal: _cnicBackImage == null
                          ? 'Upload File'.tr()
                          : _cnicBackImage!.path
                              .split('/')
                              .last
                              .toString()
                              .replaceAll('scaled_', ''),
                      fileName: 'Upload CNIC Back Image'.tr()),
                ),
                const SizedBox(
                  height: 18,
                ),
                CustomTextField(
                  controller: _passwordController,
                  icon: "assets/svg/lock_icon.svg",
                  text: 'Password'.tr(),
                  onTap: () {},
                  keyBoardType: TextInputType.text,
                  isPassword: true,
                ),
                const SizedBox(
                  height: 18,
                ),
                CustomTextField(
                  icon: "assets/svg/lock_icon.svg",
                  text: 'Confirm Password'.tr(),
                  onTap: () {},
                  controller: _confirmPasswordController,
                  keyBoardType: TextInputType.text,
                  isPassword: true,
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    IconButton(
                        onPressed: () {
                          isChecked = !isChecked;
                          setState(() {});
                        },
                        icon: Icon(isChecked
                            ? Icons.check_box
                            : Icons.check_box_outline_blank)),
                    Expanded(
                      child: new RichText(
                        text: new TextSpan(
                          text: 'By creating account you need to accept our '
                              .tr(),
                          style: DefaultTextStyle.of(context).style,
                          children: <TextSpan>[
                            new TextSpan(
                                text: 'Terms & Conditions'.tr(),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                TermsAndCondition()));
                                  },
                                style:
                                    new TextStyle(fontWeight: FontWeight.bold)),
                            new TextSpan(text: ' & '.tr()),
                            new TextSpan(
                                text: 'Privacy Policy.'.tr(),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                PrivacyPolicyView()));
                                  },
                                style:
                                    new TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 24,
                ),
                AppButton(
                    onPressed: () {
                      if (_nameController.text.isEmpty) {
                        getFlushBar(context,
                            title: 'Name cannot be empty.'.tr());
                        return;
                      }
                      if (_emailController.text.isEmpty) {
                        getFlushBar(context,
                            title: 'Email cannot be empty.'.tr());
                        return;
                      }
                      if (_phoneNumberController.text.isEmpty) {
                        getFlushBar(context,
                            title: 'Phone Number cannot be empty.'.tr());
                        return;
                      }
                      if (_phoneNumberController.text.length != 11) {
                        getFlushBar(context,
                            title: 'Kindly enter valid phone number.'.tr());
                        return;
                      }
                      if (_cnicController.text.isEmpty) {
                        getFlushBar(context,
                            title: 'CNIC cannot be empty.'.tr());
                        return;
                      }
                      if (_cnicController.text.length != 13) {
                        getFlushBar(context,
                            title: 'Kindly enter valid CNIC.'.tr());
                        return;
                      }
                      if (_selectedCity == null) {
                        getFlushBar(context,
                            title: "Kindly select your city.".tr());
                        return;
                      }
                      if (_cnicFrontImage == null) {
                        getFlushBar(context,
                            title: "Kindly attach your CNIC Front image.".tr());
                        return;
                      }
                      if (_cnicBackImage == null) {
                        getFlushBar(context,
                            title: "Kindly attach your CNIC Back image.".tr());
                        return;
                      }
                      if (_passwordController.text.isEmpty) {
                        getFlushBar(context,
                            title: 'Password cannot be empty.'.tr());
                        return;
                      }
                      if (_confirmPasswordController.text.isEmpty) {
                        getFlushBar(context,
                            title: 'Confirm Password cannot be empty.'.tr());
                        return;
                      }
                      if (_confirmPasswordController.text !=
                          _passwordController.text) {
                        getFlushBar(context,
                            title: 'Password does not match.'.tr());
                        return;
                      }
                      if (isChecked == false) {
                        getFlushBar(context,
                            title:
                                "Kindly accept our terms and conditions.".tr());
                        return;
                      }
                      _signUpUser(context: context, signUp: signUp);
                      // Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //         builder: (context) => const CarRegistrationView()));
                    },
                    btnLabel: "Create Account".tr()),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _signUpUser({
    required BuildContext context,
    required SignUpBusinessLogic signUp,
  }) async {
    isLoading = true;
    setState(() {});

    await signUp
        .registerNewRider(
      email: _emailController.text,
      password: _passwordController.text,
      cnciFront: _cnicFrontImage,
      cnicBack: _cnicBackImage,
      userModel: RiderModel(
          email: _emailController.text,
          name: _nameController.text,
          isOnline: false,
          cityID: _selectedCity!.docId.toString(),
          cityName: _selectedCity!.name.toString(),
          isApproved: false,
          cnic: _cnicController.text,
          phoneNumber: _phoneNumberController.text),
      context: context,
    )
        .then((user) async {
      isLoading = false;
      setState(() {});
      Provider.of<AppState>(context, listen: false)
          .stateStatus(StateStatus.IsFree);
      if (signUp.status == SignUpStatus.Registered) {
        showNavigationDialog(context,
            message: "Thanks for registration on our system.".tr(),
            buttonText: "Go to Next".tr(), navigation: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const CarRegistrationView()));
        }, secondButtonText: "secondButtonText", showSecondButton: false);
      } else if (signUp.status == SignUpStatus.Failed) {
        showErrorDialog(context,
            message: Provider.of<ErrorString>(context, listen: false)
                .getErrorString());
      }
    }).onError((error, stackTrace) {
      isLoading = false;
      setState(() {});
      showErrorDialog(context, message: "An undefined error occurred.".tr());
    });
  }

  _getCityDropDown() {
    return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: FrontendConfigs.kAuthColor,
          borderRadius: BorderRadius.circular(5),
        ),
        child: DropdownButton(
          dropdownColor: Colors.white,
          padding: EdgeInsets.zero,
          isExpanded: true,
          underline: const SizedBox(),
          icon: Padding(
            padding: const EdgeInsets.only(top: 10.0, right: 10),
            child: Icon(
              Icons.arrow_drop_down,
              color: FrontendConfigs.kPrimaryColor,
            ),
          ),
          hint: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Center(
                  child: Text(
                    "Select City".tr(),
                    style: TextStyle(
                        fontSize: 16,
                        color: FrontendConfigs.kIconColor,
                        fontWeight: FontWeight.w400),
                  ),
                ),
              ),
            ],
          ),
          value: _selectedCity,
          iconEnabledColor: FrontendConfigs.kPrimaryColor,
          iconDisabledColor: FrontendConfigs.kPrimaryColor,
          style: TextStyle(
              fontSize: 12, color: Colors.black, fontWeight: FontWeight.w500),
          onChanged: (newValue) async {
            setState(() {
              _selectedCity = newValue;
            });
          },
          items: cityList.map((valueItem) {
            return DropdownMenuItem(
                value: valueItem,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    valueItem.name.toString().tr(),
                    style: TextStyle(
                      color: FrontendConfigs.kIconColor,
                      fontSize: 14,
                    ),
                  ),
                ));
          }).toList(),
        ));
  }

  Future getCNICFrontImage() async {
    XFile? res = await ImagePicker()
        .pickImage(source: ImageSource.gallery, imageQuality: 50);
    setState(() {
      if (res != null) {
        _cnicFrontImage = File(res.path);
      } else {
        print('No image selected.');
      }
    });
  }

  Future getCNICBackImage() async {
    XFile? res = await ImagePicker()
        .pickImage(source: ImageSource.gallery, imageQuality: 50);
    setState(() {
      if (res != null) {
        _cnicBackImage = File(res.path);
      } else {
        print('No image selected.');
      }
    });
  }
}
