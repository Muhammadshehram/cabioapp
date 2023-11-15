import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riding_app/infrastructure/models/rider.dart';
import 'package:riding_app/infrastructure/models/rider_vehicle.dart';

class RiderServices {
  ///Stream All Riders
  ///Stream Rider By ID
  Stream<RiderModel> fetchUserData(String uid) {
    return FirebaseFirestore.instance
        .collection('riderCollection')
        .doc(uid)
        .snapshots()
        .map((event) => RiderModel.fromJson(event.data()!));
  }

  ///Stream Rider Vehicle Details
  Stream<List<RiderVehicleModel>> streamRiderVehicle(String uid) {
    return FirebaseFirestore.instance
        .collection('riderCollection')
        .doc(uid)
        .collection('vehicleCollection')
        .snapshots()
        .map((event) => event.docs
            .map((e) => RiderVehicleModel.fromJson(e.data()))
            .toList());
  }
}
