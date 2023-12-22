import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riding_app/infrastructure/models/ride.dart';
import 'package:riding_app/infrastructure/models/rider.dart';

class RideServices {
  ///Create Ride
  Future<String> createRide({required RideModel model}) async {
    DocumentReference docRef =
        FirebaseFirestore.instance.collection('rideCollection').doc();
    await docRef.set(model.toJson(docRef.id));
    return docRef.id.toString();
  }

  ///Stream Ride By ID
  Stream<RideModel> streamRideByID(String uid) {
    return FirebaseFirestore.instance
        .collection('rideCollection')
        .doc(uid)
        .snapshots()
        .map((event) => RideModel.fromJson(event.data()!));
  }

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

  ///Stream Rider Rides
  Stream<List<RideModel>> streamRiderCancelledRides(String userID) {
    return FirebaseFirestore.instance
        .collection('rideCollection')
        .where('riderID', isEqualTo: userID)
        .where('isCancelled', isEqualTo: true)
        .where('isPending', isEqualTo: false)
        .snapshots()
        .map((event) =>
            event.docs.map((e) => RideModel.fromJson(e.data())).toList());
  }

  ///Stream Rider Rides
  Stream<List<RideModel>> streamRiderCompletedRides(String userID) {
    return FirebaseFirestore.instance
        .collection('rideCollection')
        .where('riderID', isEqualTo: userID)
        .where('isCompleted', isEqualTo: true)
        .where('isPending', isEqualTo: false)
        .snapshots()
        .map((event) =>
            event.docs.map((e) => RideModel.fromJson(e.data())).toList());
  }

  ///Stream Riders Rides
  Stream<List<RideModel>> streamRiderRides(String userID) {
    return FirebaseFirestore.instance
        .collection('rideCollection')
        .where('riderID', isEqualTo: userID)
        .where('isCompleted', isEqualTo: true)
        .snapshots()
        .map((event) =>
            event.docs.map((e) => RideModel.fromJson(e.data())).toList());
  }

  ///Stream Active Rides
  Stream<List<RideModel>> streamActiveRides(String userID) {
    return FirebaseFirestore.instance
        .collection('rideCollection')
        .where('isPending', isEqualTo: true)
        .where('riders', arrayContains: userID)
        .snapshots()
        .map((event) =>
            event.docs.map((e) => RideModel.fromJson(e.data())).toList());
  }

  ///Cancel Ride
  Future<void> cancelRide(
      {required String userID, required String rideID}) async {
    return await FirebaseFirestore.instance
        .collection('rideCollection')
        .doc(rideID)
        .update({"isCancelled": true, 'isPending': false});
  }

  ///Send Ride
  Future sendRide({required String rideID, required String driverID}) async {
    return await FirebaseFirestore.instance
        .collection('rideCollection')
        .doc(rideID)
        .update({
      'riders': FieldValue.arrayUnion([driverID]),
    });
  }

  ///Accept Ride
  Future acceptRide({required String rideID, required RiderModel model}) async {
    return await FirebaseFirestore.instance
        .collection('rideCollection')
        .doc(rideID)
        .update({
      'isPending': false,
      'riderID': model.docId.toString(),
      'riderName': model.name.toString(),
      'riderImage': model.image.toString(),
      'riderPhoneNumber': model.phoneNumber.toString(),
      'isProcessed': true,
    });
  }

  ///Reject Ride
  Future rejectRide({required String rideID, required RiderModel model}) async {
    return await FirebaseFirestore.instance
        .collection('rideCollection')
        .doc(rideID)
        .update({
      'rejectedUsers': FieldValue.arrayUnion([model.docId.toString()]),
    });
  }

  ///Finish Ride
  Future finishRide({required String rideID, required RideModel model}) async {
    return await FirebaseFirestore.instance
        .collection('rideCollection')
        .doc(rideID)
        .update({
      'isCompleted': true,
    });
  }

  ///Start Ride
  Future startRide({required String rideID, required RideModel model}) async {
    return await FirebaseFirestore.instance
        .collection('rideCollection')
        .doc(rideID)
        .update({
      'isArrived': true,
    });
  }
}
