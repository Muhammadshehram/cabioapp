import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riding_app/application/user_provider.dart';
import 'package:riding_app/infrastructure/models/ride.dart';
import 'package:riding_app/infrastructure/services/ride.dart';
import 'package:riding_app/presentation/elements/flush_bar.dart';

import '../../../../../../configuration/frontend_configs.dart';
import '../../../../../elements/custom_text.dart';
import '../../pickup_view.dart';

class RideDetailsCard extends StatefulWidget {
  final RideModel model;
  final BuildContext mainContext;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  const RideDetailsCard(
      {super.key,
      required this.model,
      required this.mainContext,
      required this.onAccept,
      required this.onReject});

  @override
  State<RideDetailsCard> createState() => _RideDetailsCardState();
}

class _RideDetailsCardState extends State<RideDetailsCard> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    var user = Provider.of<UserProvider>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3.0, horizontal: 15),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: "Customer Details",
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              Row(
                children: [
                  CustomText(
                    text: "Name: ",
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                  CustomText(
                    text: widget.model.userName.toString(),
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
              Row(
                children: [
                  CustomText(
                    text: "Phone Number: ",
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                  CustomText(
                    text: widget.model.userPhoneNumber.toString(),
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
              Divider(),
              CustomText(
                text: "Address Details",
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(
                height: 5,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: "PickUp Location: ",
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                  CustomText(
                    text: widget.model.from.toString(),
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: "Drop Off Location: ",
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                  CustomText(
                    text: widget.model.to.toString(),
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
              Divider(),
              const SizedBox(
                height: 8,
              ),
              CustomText(
                text: "Ride Details",
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              Row(
                children: [
                  CustomText(
                    text: "Distance: ",
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                  CustomText(
                    text: widget.model.distance.toString() + " Km",
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
              Row(
                children: [
                  CustomText(
                    text: "Charges: ",
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                  CustomText(
                    text: "PKR: " + widget.model.amount.toString() + "/-",
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
              const SizedBox(
                height: 8,
              ),
              Divider(
                color: FrontendConfigs.kIconColor,
              ),
              const SizedBox(
                height: 8,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: widget.onAccept,
                      child: Container(
                        height: 45,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            color: const Color(0xff252525).withOpacity(0.15)),
                        child: Center(
                          child: CustomText(
                            text: 'Reject',
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: widget.onAccept,
                      child: Container(
                        height: 45,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          color: FrontendConfigs.kPrimaryColor,
                        ),
                        child: Center(
                            child: CustomText(
                          text: 'Accept',
                          color: Colors.white,
                        )),
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
