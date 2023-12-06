import 'package:flutter/material.dart';

import '../../../../../../elements/custom_text.dart';


class UploadFileWidget extends StatelessWidget {
  const UploadFileWidget({Key? key, required this.btnLebal, required this.fileName})
      : super(key: key);
  final String btnLebal;
  final String fileName;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment:MainAxisAlignment.spaceBetween,
      children: [
        CustomText(
          text: fileName,
        ),
        SizedBox(height: 10,),
        Container(
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            color:Colors.white,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.black, width: 0.3)),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0,horizontal: 8),
            child: Center(
              child: CustomText(
                text: btnLebal,
              ),
            ),
          ),
        )
      ],
    );
  }
}
