import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../configuration/frontend_configs.dart';
import '../../../../infrastructure/models/ride.dart';
import '../../../elements/custom_text.dart';

class ProfileWidget extends StatelessWidget {
  final RideModel model;

  ProfileWidget({Key? key, required this.onTapped, required this.model})
      : super(key: key);
  VoidCallback onTapped;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTapped,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(100),

                child: CachedNetworkImage(
                  imageUrl: model.riderImage.toString(),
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
                width: 11,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: model.riderName.toString(),
                    color: const Color(0xff3F3D56),
                    fontWeight: FontWeight.w600,
                  ),
                  const SizedBox(
                    height: 3,
                  ),
                  CustomText(
                    text: "Mercedes Benz E-Class",
                    color: FrontendConfigs.kIconColor,
                  ),
                ],
              )
            ],
          ),
          Row(
            children: [
              Column(
                children: [
                  Row(
                    children: [
                      SvgPicture.asset("assets/svg/star_icon.svg"),
                      const SizedBox(
                        width: 3,
                      ),
                      CustomText(text: '4.9')
                    ],
                  ),
                  const SizedBox(
                    height: 3,
                  ),
                  CustomText(text: 'HAX-234')
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
