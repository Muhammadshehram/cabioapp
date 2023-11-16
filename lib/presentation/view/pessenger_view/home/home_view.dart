import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_maps_place_picker_mb/google_maps_place_picker.dart';
import 'package:provider/provider.dart';
import 'package:riding_app/application/lat_lng.dart';
import 'package:riding_app/application/user_provider.dart';
import 'package:riding_app/presentation/elements/app_button.dart';
import 'package:riding_app/presentation/elements/flush_bar.dart';
import 'package:riding_app/presentation/elements/processing_widget.dart';
import 'package:riding_app/presentation/view/pessenger_view/select_car/select_car_view.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';

import '../../../../application/location_helper.dart';
import 'layout/bottom_sheets/pick_up_sheet.dart';
import 'layout/widget/home_field.dart';

class HomeView extends StatefulWidget {
  @override
  State<HomeView> createState() => HomeViewState();
}

class HomeViewState extends State<HomeView> {
  TextEditingController _pickUpController = TextEditingController();
  TextEditingController _dropLocationController = TextEditingController();
  final Completer<GoogleMapController> _controller = Completer();
  BitmapDescriptor? destinationIcon;
  double lat = 0.0;
  double lng = 0.0;

  Set<Marker> markers = {};
  PickResult? fromResult;
  PickResult? toResult;

  @override
  void initState() {
    var location = Provider.of<LocationProvider>(context,listen: false);
    LocationHelper().determinePosition().then((value) async {
      lat = value.latitude;
      lng = value.longitude;
      location.saveCurrentLocation(value);

      setState(() {});
      markers.addAll([
        Marker(
          markerId: const MarkerId('2'),
          position: LatLng(value.latitude, value.longitude),
        ),
      ]);
      setState(() {});
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    print(markers.length);
    return lat == 0
        ? Center(
            child: ProcessingWidget(),
          )
        : Scaffold(
            body: Stack(children: [
              GoogleMap(
                zoomControlsEnabled: false,
                mapType: MapType.normal,
                mapToolbarEnabled: false,
                myLocationEnabled: true,
                markers: markers,
                initialCameraPosition: CameraPosition(
                  target: LatLng(lat, lng),
                  tilt: 30.440717697143555,
                  zoom: 16.4746,
                ),
                onMapCreated: (GoogleMapController controller) {
                  _controller.complete(controller);
                },
              ),
              SlidingUpPanel(
                minHeight: 250,
                maxHeight: 250,
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12)),
                panel: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 12,
                      ),
                      Container(
                        alignment: Alignment.center,
                        height: 3,
                        width: 36,
                        decoration: BoxDecoration(
                          color: const Color(0xffE0E0E0),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      const SizedBox(
                        height: 18,
                      ),
                      HomeField(
                          svg: 'assets/svg/pickup_icon.svg',
                          hint: 'Enter your pickup location',
                          controller: _pickUpController,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PlacePicker(
                                  apiKey: Platform.isAndroid
                                      ? "AIzaSyAuJYLmzmglhCpBYTn0BjbJhjWYg0fPEEA"
                                      : "YOUR IOS API KEY",
                                  onPlacePicked: (result) {
                                    _pickUpController = TextEditingController(
                                        text:
                                            result.formattedAddress.toString());
                                    fromResult = result;
                                    setState(() {});
                                    Navigator.of(context).pop();
                                  },
                                  initialPosition: LatLng(lat, lng),
                                  useCurrentLocation: true,
                                  resizeToAvoidBottomInset:
                                      false, // only works in page mode, less flickery, remove if wrong offsets
                                ),
                              ),
                            );
                          },
                          inputType: TextInputType.text),
                      const SizedBox(
                        height: 18,
                      ),
                      HomeField(
                          svg: 'assets/svg/location_icon.svg',
                          hint: 'Where you want to go?',
                          controller: _dropLocationController,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PlacePicker(
                                  apiKey: Platform.isAndroid
                                      ? "AIzaSyAuJYLmzmglhCpBYTn0BjbJhjWYg0fPEEA"
                                      : "YOUR IOS API KEY",
                                  onPlacePicked: (result) {
                                    _dropLocationController =
                                        TextEditingController(
                                            text: result.formattedAddress
                                                .toString());
                                    toResult = result;
                                    setState(() {});
                                    Navigator.of(context).pop();
                                  },
                                  initialPosition: LatLng(lat, lng),
                                  useCurrentLocation: true,
                                  resizeToAvoidBottomInset:
                                      false, // only works in page mode, less flickery, remove if wrong offsets
                                ),
                              ),
                            );
                          },
                          inputType: TextInputType.text),
                      const SizedBox(
                        height: 18,
                      ),
                      AppButton(
                          onPressed: () {
                            if (_pickUpController.text.isEmpty) {
                              getFlushBar(context,
                                  title: "Kindly select your pickup location.");
                              return;
                            }
                            if (_dropLocationController.text.isEmpty) {
                              getFlushBar(context,
                                  title:
                                      "Kindly select your drop off location.");
                              return;
                            }
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => SelectCarView(
                                          from: _pickUpController.text,
                                          to: _dropLocationController.text,
                                          fromLat: fromResult!
                                              .geometry!.location.lat,
                                          fromLng: fromResult!
                                              .geometry!.location.lng,
                                          toLat:
                                              toResult!.geometry!.location.lat,
                                          toLng:
                                              toResult!.geometry!.location.lng,
                                        )));
                          },
                          btnLabel: "Select Vehicle")
                    ],
                  ),
                ),
              )
            ]),
          );
  }
}
