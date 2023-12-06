import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../configuration/frontend_configs.dart';

class CustomTextField extends StatefulWidget {
  CustomTextField({
    Key? key,
    this.controller,
    required this.icon,
    required this.text,
    this.isSecure = true,
    this.isPassword = false,
    this.isNumberField = false,
    required this.onTap,
    required this.keyBoardType,
  }) : super(key: key);
  final String icon;
  final String text;
  bool isSecure;
  final TextInputType keyBoardType;

  bool isPassword;
  bool isNumberField;
  TextEditingController? controller;
  final VoidCallback onTap;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: TextFormField(
        keyboardType: widget.keyBoardType,
        controller: widget.controller,
        obscureText: widget.isSecure,
        inputFormatters: widget.isNumberField
            ? [FilteringTextInputFormatter.digitsOnly]
            : null,
        decoration: InputDecoration(
          hintText: widget.text,
          hintStyle: TextStyle(
              color: FrontendConfigs.kIconColor,
              fontSize: 14,
              letterSpacing: 1.5,
              fontWeight: FontWeight.w400),
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide:
                  BorderSide(color: FrontendConfigs.kIconColor, width: 0.5)),
          fillColor: Colors.white,
          suffixIcon: widget.isPassword
              ? InkWell(
                  onTap: () {
                    setState(() {
                      widget.isSecure = !widget.isSecure;
                    });
                    return widget.onTap();
                  },
                  child: widget.isSecure
                      ? Icon(Icons.visibility_off_outlined,
                          color: FrontendConfigs.kIconColor, size: 20)
                      : Icon(
                          Icons.remove_red_eye_outlined,
                          color: FrontendConfigs.kIconColor,
                          size: 20,
                        ))
              : null,
          filled: true,
          prefixIcon: Padding(
            padding: const EdgeInsets.all(15.0),
            child: SvgPicture.asset(
              widget.icon,
            ),
          ),
        ),
      ),
    );
  }
}
