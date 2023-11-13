// To parse this JSON data, do
//
//     final rideModel = rideModelFromJson(jsonString);

import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

RideModel rideModelFromJson(String str) => RideModel.fromJson(json.decode(str));

String rideModelToJson(RideModel data) => json.encode(data.toJson());

class RideModel {
  String? docId;
  Timestamp? createdAt;
  String? from;
  String? to;
  String? riderId;
  String? riderName;
  String? riderImage;
  String? riderPhoneNumber;
  num? distance;
  num? travelTime;
  num? amount;
  bool? isCompleted;
  bool? isCancelled;
  bool? isPending;
  num? lat;
  num? lng;
  String? userId;
  String? userName;
  String? userImage;
  String? userPhoneNumber;

  RideModel({
    this.docId,
    this.createdAt,
    this.from,
    this.to,
    this.riderId,
    this.riderName,
    this.riderImage,
    this.riderPhoneNumber,
    this.distance,
    this.travelTime,
    this.amount,
    this.isCompleted,
    this.isCancelled,
    this.isPending,
    this.lat,
    this.lng,
    this.userId,
    this.userName,
    this.userImage,
    this.userPhoneNumber,
  });

  factory RideModel.fromJson(Map<String, dynamic> json) => RideModel(
    docId: json["docID"],
    createdAt: json["createdAt"],
    from: json["from"],
    to: json["to"],
    riderId: json["riderID"],
    riderName: json["riderName"],
    riderImage: json["riderImage"],
    riderPhoneNumber: json["riderPhoneNumber"],
    distance: json["distance"],
    travelTime: json["travelTime"],
    amount: json["amount"],
    isCompleted: json["isCompleted"],
    isCancelled: json["isCancelled"],
    lat: json["lat"],
    lng: json["lng"],
    userId: json["userID"],
    userName: json["userName"],
    userImage: json["userImage"],
    userPhoneNumber: json["userPhoneNumber"],
    isPending: json["isPending"],
  );

  Map<String, dynamic> toJson() => {
    "docID": docId,
    "createdAt": Timestamp.now(),
    "from": from,
    "to": to,
    "riderID": riderId,
    "riderName": riderName,
    "riderImage": riderImage,
    "riderPhoneNumber": riderPhoneNumber,
    "distance": distance,
    "travelTime": travelTime,
    "amount": amount,
    "isCompleted": false,
    "isCancelled": false,
    "isPending": true,
    "lat": lat,
    "lng": lng,
    "userID": userId,
    "userName": userName,
    "userImage": userImage,
    "userPhoneNumber": userPhoneNumber,
  };
}
