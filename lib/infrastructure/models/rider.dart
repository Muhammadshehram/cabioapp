// To parse this JSON data, do
//
//     final riderModel = riderModelFromJson(jsonString);

import 'dart:convert';

RiderModel riderModelFromJson(String str) => RiderModel.fromJson(json.decode(str));

String riderModelToJson(RiderModel data) => json.encode(data.toJson());

class RiderModel {
  String? docId;
  int? name;
  String? phoneNumber;
  int? createdAt;

  RiderModel({
    this.docId,
    this.name,
    this.phoneNumber,
    this.createdAt,
  });

  factory RiderModel.fromJson(Map<String, dynamic> json) => RiderModel(
    docId: json["docID"],
    name: json["name"],
    phoneNumber: json["phoneNumber"],
    createdAt: json["createdAt"],
  );

  Map<String, dynamic> toJson() => {
    "docID": docId,
    "name": name,
    "phoneNumber": phoneNumber,
    "createdAt": createdAt,
  };
}
