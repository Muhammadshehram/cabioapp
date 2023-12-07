import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riding_app/infrastructure/models/vehicle.dart';

class VehicleServices {
  ///Stream Vehicles
  Stream<List<VehicleModel>> streamVehicles() {
    return FirebaseFirestore.instance
        .collection('vehicleCollection')
        .snapshots()
        .map((event) =>
            event.docs.map((e) => VehicleModel.fromJson(e.data())).toList());
  }

  ///Fetch Vehicles
  Future<List<VehicleModel>> fetchVehicles() {
    return FirebaseFirestore.instance
        .collection('vehicleCollection')
        .get()
        .then((event) =>
            event.docs.map((e) => VehicleModel.fromJson(e.data())).toList());
  }
}
