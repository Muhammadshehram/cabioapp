// To parse this JSON data, do
//
//     final riderModel = riderModelFromJson(jsonString);

import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

RiderModel riderModelFromJson(String str) =>
    RiderModel.fromJson(json.decode(str));

String riderModelToJson(RiderModel data) => json.encode(data.toJson(data.docId.toString()));

class RiderModel {
  String? docId;
  String? name;
  String? phoneNumber;
  String? image;
  String? email;
  int? createdAt;

  RiderModel({
    this.docId,
    this.name,
    this.phoneNumber,
    this.createdAt,
    this.email,
    this.image,
  });

  factory RiderModel.fromJson(Map<String, dynamic> json) => RiderModel(
        docId: json["docID"],
        name: json["name"],
        phoneNumber: json["phoneNumber"],
        createdAt: json["createdAt"],
        image: json["image"],
        email: json["email"],
      );

  Map<String, dynamic> toJson(String docID) => {
        "docID": docID,
        "name": name,
        "phoneNumber": phoneNumber,
        "image": image,
        "createdAt": Timestamp.now().millisecondsSinceEpoch,
        "email": email,
      };
}
