// To parse this JSON data, do
//
//     final riderVehicleModel = riderVehicleModelFromJson(jsonString);

import 'dart:convert';

RiderVehicleModel riderVehicleModelFromJson(String str) => RiderVehicleModel.fromJson(json.decode(str));

String riderVehicleModelToJson(RiderVehicleModel data) => json.encode(data.toJson());

class RiderVehicleModel {
  String? docId;
  String? vehicleName;
  String? vehiclePlateNumber;
  int? createdAt;

  RiderVehicleModel({
    this.docId,
    this.vehicleName,
    this.vehiclePlateNumber,
    this.createdAt,
  });

  factory RiderVehicleModel.fromJson(Map<String, dynamic> json) => RiderVehicleModel(
    docId: json["docID"],
    vehicleName: json["vehicleName"],
    vehiclePlateNumber: json["vehiclePlateNumber"],
    createdAt: json["createdAt"],
  );

  Map<String, dynamic> toJson() => {
    "docID": docId,
    "vehicleName": vehicleName,
    "vehiclePlateNumber": vehiclePlateNumber,
    "createdAt": createdAt,
  };
}
