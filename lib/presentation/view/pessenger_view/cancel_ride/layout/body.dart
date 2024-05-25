import 'package:flutter/material.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:provider/provider.dart';
import 'package:riding_app/infrastructure/models/rider.dart';
import 'package:riding_app/infrastructure/services/ride.dart';
import 'package:riding_app/infrastructure/services/rider.dart';
import 'package:riding_app/presentation/view/driver_view/home/home_view.dart';
import 'package:riding_app/presentation/view/pessenger_view/bottom_nav_bar/bottom_nav_bar_view.dart';

import '../../../../../application/user_provider.dart';
import '../../../../../configuration/frontend_configs.dart';
import '../../../../elements/app_button.dart';
import '../../../../elements/auth_field.dart';
import '../../../../elements/custom_text.dart';
import '../../../../elements/flush_bar.dart';
import '../../../../elements/navigation_dialog.dart';
import '../../../../elements/processing_widget.dart';

class CancelRideBody extends StatefulWidget {
  final String rideID;
  final String riderID;
  final bool isRider;

  CancelRideBody(
      {Key? key,
      required this.rideID,
      required this.riderID,
      required this.isRider})
      : super(key: key);

  @override
  State<CancelRideBody> createState() => _CancelRideBodyState();
}

class _CancelRideBodyState extends State<CancelRideBody> {
  bool isLoading = false;

  List<String> reasons = [
    "Captain ia too far away",
    "I don't need a ride anymore.",
    "Captain asked me to cancel.",
    "I found another ride.",
    "Car wasn't suitable.",
    "Captain had low rating.",
    "I wasn't ready.",
    "I booked by mistake",
    "Captain not moving.",
    "I want to change my booking details",
    "I couldn't contact the captain.",
    "Captain couldn't find my location.",
    "Other",
  ];
  List<String> riderReasons = [
    "Passenger is too far away.",
    "Passenger is not responding.",
    "Passenger asked me to cancel.",
    "Passenger had low rating.",
    "I wasn't ready.",
    "Other",
  ];

  String selectedReason = "";
  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var user = Provider.of<UserProvider>(context);
    return LoadingOverlay(
      isLoading: isLoading,
      progressIndicator: const ProcessingWidget(),
      color: Colors.transparent,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 30,
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.0),
              child: Text(
                "Please select the reason of cancellation.",
                style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.0),
              child: Text(
                "Help us understand what's happening with this ride. How would you describe it?",
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            if (!widget.isRider)
              ...reasons
                  .map((e) => Column(
                        children: [
                          ListTile(
                            selected: selectedReason == e,
                            selectedTileColor:
                                FrontendConfigs.kPrimaryColor.withOpacity(0.3),
                            onTap: () {
                              selectedReason = e;
                              setState(() {});
                            },
                            trailing: const Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.black,
                              size: 15,
                            ),
                            title: Text(
                              e.toString(),
                              style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                          const Divider(
                            height: 0,
                          )
                        ],
                      ))
                  .toList()
            else
              ...riderReasons
                  .map((e) => Column(
                        children: [
                          ListTile(
                            selected: selectedReason == e,
                            selectedTileColor:
                                FrontendConfigs.kPrimaryColor.withOpacity(0.3),
                            onTap: () {
                              selectedReason = e;
                              setState(() {});
                            },
                            trailing: const Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.black,
                              size: 15,
                            ),
                            title: Text(
                              e.toString(),
                              style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                          const Divider(
                            height: 0,
                          )
                        ],
                      ))
                  .toList(),
            SizedBox(
              height: 10,
            ),
            if (selectedReason == "Other")
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: CustomTextField(
                  text: 'Kindly provide reason...',
                  keyBoardType: TextInputType.text,
                  isPassword: false,
                  isSecure: false,
                  controller: controller,
                  onTap: () {},
                  icon: '',
                ),
              ),
            SizedBox(
              height: 24,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: AppButton(
                btnLabel: 'Submit Report',
                onPressed: () async {
                  if (selectedReason == "") {
                    getFlushBar(context, title: "Kindly select reason.");
                    return;
                  }
                  if (selectedReason == "Other") {
                    if (controller.text.isEmpty) {
                      getFlushBar(context, title: "Kindly write reason.");
                      return;
                    }
                  }
                  isLoading = true;
                  setState(() {});
                  try {
                    await RideServices()
                        .cancelRide(
                            rideID: widget.rideID.toString(),
                            riderID: widget.riderID.toString(),
                            reason: selectedReason,
                            userID: widget.isRider
                                ? user.getRiderDetails()!.docId.toString()
                                : user.getUserDetails()!.docId.toString())
                        .then((value) {
                      RiderServices()
                          .updateBusyStatus(
                              model: RiderModel(
                                  docId: widget.riderID.toString(),
                                  isBusy: false,
                                  rideID: ""))
                          .then((value) {
                        showNavigationDialog(context,
                            message: "Ride has been cancelled successfully.",
                            buttonText: "Okay", navigation: () {
                          if (widget.isRider) {
                            RiderServices().updateBusyStatus(
                                model: RiderModel(
                                    docId: user
                                        .getRiderDetails()!
                                        .docId
                                        .toString(),
                                    rideID: "",
                                    isBusy: false));
                            Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => DriverHomeView()),
                                (route) => false);
                          } else {
                            Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => BottomNavBarView()),
                                (route) => false);
                          }
                        },
                            secondButtonText: "secondButtonText",
                            showSecondButton: false);
                      });
                    });
                  } catch (e) {
                    getFlushBar(context, title: e.toString());
                  } finally {
                    isLoading = false;
                    setState(() {});
                  }
                },
              ),
            ),
            SizedBox(
              height: 40,
            ),
          ],
        ),
      ),
    );
  }
}
