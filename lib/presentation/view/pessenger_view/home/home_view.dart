import 'dart:async';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:riding_app/presentation/elements/app_button.dart';
import 'package:riding_app/presentation/elements/flush_bar.dart';
import 'package:riding_app/presentation/view/pessenger_view/select_car/select_car_view.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';

import 'layout/bottom_sheets/pick_up_sheet.dart';
import 'layout/widget/home_field.dart';

class HomeView extends StatefulWidget {
  @override
  State<HomeView> createState() => HomeViewState();
}

class HomeViewState extends State<HomeView> {
  final TextEditingController _pickUpController = TextEditingController();
  final TextEditingController _dropLocationController = TextEditingController();
  final Completer<GoogleMapController> _controller = Completer();
  BitmapDescriptor? destinationIcon;
  static const CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962),
    zoom: 14.4746,
  );
  Set<Marker> markers = {};
  static const CameraPosition _kLake = CameraPosition(
      bearing: 192.8334901395799,
      target: LatLng(37.43296265331129, -122.08832357078792),
      tilt: 59.440717697143555,
      zoom: 19.151926040649414);

  Future<Uint8List> getBytesFromAsset(String path, int width) async {
    ByteData data = await rootBundle.load(path);
    ui.Codec codec = await ui.instantiateImageCodec(data.buffer.asUint8List(),
        targetWidth: width);
    ui.FrameInfo fi = await codec.getNextFrame();
    return (await fi.image.toByteData(format: ui.ImageByteFormat.png))!
        .buffer
        .asUint8List();
  }

  Future setSourceAndDestinationIcons() async {
    final Uint8List icon1 =
        await getBytesFromAsset('assets/images/marker.png', 240);

    destinationIcon = await BitmapDescriptor.fromBytes(icon1);
    setState(() {});
    return Future.value(true);
  }

  @override
  void initState() {
    setSourceAndDestinationIcons().then((value) {
      markers.addAll([
        Marker(
            markerId: const MarkerId('2'),
            position: const LatLng(37.42796133580664, -122.085749655962),
            icon: destinationIcon!),
        // Polyline(polylineId: )
      ]);
      setState(() {});
    });
    // Timer(const Duration(seconds: 3), () => piUpLocationBottomSheet(context));

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    print(markers.length);
    return Scaffold(
      body: Stack(children: [
        GoogleMap(
          zoomControlsEnabled: false,
          mapType: MapType.normal,
          mapToolbarEnabled: false,
          markers: markers,
          initialCameraPosition: _kGooglePlex,
          onMapCreated: (GoogleMapController controller) {
            _controller.complete(controller);
          },
        ),
        SlidingUpPanel(
          minHeight: 250,
          maxHeight: 250,
          borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12), topRight: Radius.circular(12)),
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
                    inputType: TextInputType.text),
                const SizedBox(
                  height: 18,
                ),
                HomeField(
                    svg: 'assets/svg/location_icon.svg',
                    hint: 'Where you want to go?',
                    controller: _dropLocationController,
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
                            title: "Kindly select your drop off location.");
                        return;
                      }
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => SelectCarView(
                                    from: _pickUpController.text,
                                    to: _dropLocationController.text,
                                    fromLat: 33.6844,
                                    fromLng: 73.0479,
                                    toLat: 33.4365,
                                    toLng: 72.0172,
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
