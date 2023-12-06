import 'dart:async';
import 'dart:ui' as ui;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:riding_app/application/user_provider.dart';
import 'package:riding_app/infrastructure/models/rider.dart';
import 'package:riding_app/infrastructure/services/rider.dart';
import 'package:riding_app/presentation/elements/processing_widget.dart';
import '../../../../../application/lat_lng.dart';
import '../../../../../application/location_helper.dart';
import '../../layout/driver_home_switch.dart';
import '../home_view.dart';
import 'widgets/request_bottom_sheet.dart';

class DriverHomeBody extends StatefulWidget {
  @override
  State<DriverHomeBody> createState() => DriverHomeBodyState();
}

class DriverHomeBodyState extends State<DriverHomeBody> {
  double lat = 0.0;
  double lng = 0.0;
  BitmapDescriptor? destinationIcon;
  final Completer<GoogleMapController> _controller = Completer();

  @override
  void initState() {
    var location = Provider.of<LocationProvider>(context, listen: false);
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
        await getBytesFromAsset('assets/images/p_marker.png', 120);

    destinationIcon = await BitmapDescriptor.fromBytes(icon1);
    setState(() {});
    return Future.value(true);
  }

  @override
  Widget build(BuildContext context) {
    var user = Provider.of<UserProvider>(context);
    print(markers.length);
    return StreamProvider.value(
        value: RiderServices()
            .fetchUserData(user.getRiderDetails()!.docId.toString()),
        initialData: RiderModel(),
        builder: (context, child) {
          RiderModel riderModel = context.watch<RiderModel>();
          return riderModel.docId == null
              ? Center(
                  child: ProcessingWidget(),
                )
              : lat == 0
                  ? Center(
                      child: ProcessingWidget(),
                    )
                  : Stack(children: [
                      GoogleMap(
                        zoomControlsEnabled: false,
                        mapType: MapType.normal,
                        mapToolbarEnabled: false,
                        myLocationEnabled: false,
                        compassEnabled: false,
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
                      SwitchWidget(
                        model: riderModel,
                        onPressed: () {
                          scaffoldKey.currentState?.openDrawer();
                        },
                      ),
                    ]);
        });
  }
}
