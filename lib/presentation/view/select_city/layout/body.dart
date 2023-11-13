import 'package:flutter/material.dart';
import 'package:riding_app/configuration/frontend_configs.dart';

import '../../../elements/custom_text.dart';
import 'custom_button.dart';

class SelectCityBody extends StatelessWidget {
  const SelectCityBody({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 60,
              ),
              Image.asset(
                "assets/images/logo.png",
                height: 100,
                width: 100,
              ),
              const SizedBox(
                height: 18,
              ),
              RichText(
                  text:  TextSpan(
                      text: "  Be your own ",
                      style: TextStyle(
                          color: Color(0xff2F2E41),
                          fontWeight: FontWeight.w400,
                          // letterSpacing: 2,
                          fontSize: 15),
                      children: [
                    TextSpan(
                      text: "Ride",
                      style: TextStyle(
                          color:FrontendConfigs.kPrimaryColor,
                          fontWeight: FontWeight.w600,
                          // letterSpacing: 2,
                          fontSize: 15),
                    )
                  ])),
              const SizedBox(
                height: 44,
              ),
              CustomText(
                text: "Select your city",
                fontSize: 21,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.5,
              ),
              const SizedBox(
                height: 12,
              ),
               CityButton(btnLabel: "Kohat"),
              const SizedBox(
                height: 18,
              ),
               CityButton(btnLabel: "Karak"),
              const SizedBox(
                height: 18,
              ),

            ],
          ),
        ),
      ),
    );
  }
}
