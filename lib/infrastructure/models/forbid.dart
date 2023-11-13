// To parse this JSON data, do
//
//     final forbidModel = forbidModelFromJson(jsonString);

import 'dart:convert';

ForbidModel forbidModelFromJson(String str) => ForbidModel.fromJson(json.decode(str));


class ForbidModel {
  String? docId;
  String? word;
  int? createdAt;

  ForbidModel({
    this.docId,
    this.word,
    this.createdAt,
  });

  factory ForbidModel.fromJson(Map<String, dynamic> json) => ForbidModel(
    docId: json["docID"],
    word: json["word"],
    createdAt: json["createdAt"],
  );

  Map<String, dynamic> toJson(String docID) => {
    "docID": docID,
    "word": word,
    "createdAt": createdAt,
  };
}
