import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';

import '../models/user.dart';

class UserServices {
  ///Create User
  Future<void> createUser(BuildContext context,
      {required UserModel model, required String userID}) async {
    DocumentReference docRef =
        FirebaseFirestore.instance.collection('userCollection').doc(userID);
    await docRef.set(model.toJson(docRef.id));
  }

  ///Fetch User Data
  Stream<UserModel> fetchUserData(String uid) {
    return FirebaseFirestore.instance
        .collection('userCollection')
        .doc(uid)
        .snapshots()
        .map((event) => UserModel.fromJson(event.data()!));
  }

  ///Fetch User Data
  Future<UserModel> fetchUpdatedData(String uid) {
    return FirebaseFirestore.instance
        .collection('userCollection')
        .doc(uid)
        .get()
        .then((event) => event.data() == null
            ? UserModel()
            : UserModel.fromJson(event.data()!));
  }

  ///Fetch User By ID
  Future<List<UserModel>> fetchUserByID(String userID) {
    log(userID);
    return FirebaseFirestore.instance
        .collection('userCollection')
        .where("docID", isEqualTo: userID)
        .get()
        .then((event) =>
            event.docs.map((e) => UserModel.fromJson(e.data())).toList());
  }

  ///Fetch All User
  Stream<List<UserModel>> streamAlUsers() {
    return FirebaseFirestore.instance
        .collection('userCollection')
        .snapshots()
        .map((event) =>
            event.docs.map((e) => UserModel.fromJson(e.data())).toList());
  }

  ///Fetch Users
  Stream<List<UserModel>> streamUsers(String userID) {
    return FirebaseFirestore.instance
        .collection('userCollection')
        .where('docID', isNotEqualTo: userID)
        .snapshots()
        .map((event) =>
            event.docs.map((e) => UserModel.fromJson(e.data())).toList());
  }

  ///Fetch Users
  Stream<List<UserModel>> streamUsersForDeals(String dealID) {
    return FirebaseFirestore.instance
        .collection('userCollection')
        .where('dealIDs', arrayContains: dealID)
        .snapshots()
        .map((event) =>
            event.docs.map((e) => UserModel.fromJson(e.data())).toList());
  }

  ///Update User Data
  Future<void> updateUserData({required UserModel model}) async {
    return await FirebaseFirestore.instance
        .collection('userCollection')
        .doc(model.docId.toString())
        .update({
      "name": model.name.toString(),
      "phoneNumber": model.phoneNumber.toString(),
      "image": model.image.toString(),
    });
  }
  ///Update Location
  Future updateLocation({required UserModel model}) async {
    return await FirebaseFirestore.instance
        .collection('userCollection')
        .doc(model.docId.toString())
        .update({
      "lat": model.lat,
      "lng": model.lng,
    });
  }
}
