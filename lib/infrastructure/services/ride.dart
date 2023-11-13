import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riding_app/infrastructure/models/ride.dart';

class RideServices {
  ///Stream My Rides
  Stream<List<RideModel>> streamCompletedRides(String userID) {
    return FirebaseFirestore.instance
        .collection('rideCollection')
        .where('userID', isEqualTo: userID)
        .where('isCompleted', isEqualTo: true)
        .where('isPending', isEqualTo: false)
        .snapshots()
        .map((event) =>
            event.docs.map((e) => RideModel.fromJson(e.data())).toList());
  }

  ///Stream My Rides
  Stream<List<RideModel>> streamCancelledRides(String userID) {
    return FirebaseFirestore.instance
        .collection('rideCollection')
        .where('userID', isEqualTo: userID)
        .where('isCancelled', isEqualTo: true)
        .where('isPending', isEqualTo: false)
        .snapshots()
        .map((event) =>
            event.docs.map((e) => RideModel.fromJson(e.data())).toList());
  }
}
