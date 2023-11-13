// To parse this JSON data, do
//
//     final reminderModel = reminderModelFromJson(jsonString);

import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

ReminderModel reminderModelFromJson(String str) =>
    ReminderModel.fromJson(json.decode(str));

class ReminderModel {
  String? docId;
  String? start;
  String? end;
  String? title;
  int? days;
  int? createdAt;
  bool? isEnabled;

  ReminderModel({
    this.docId,
    this.start,
    this.end,
    this.days,
    this.createdAt,
    this.title,
    this.isEnabled,
  });

  factory ReminderModel.fromJson(Map<String, dynamic> json) => ReminderModel(
        docId: json["docID"],
        start: json["start"],
        end: json["end"],
        days: json["days"],
        createdAt: json["createdAt"],
        isEnabled: json["isEnabled"],
    title: json["title"],
      );

  Map<String, dynamic> toJson(String docID) => {
        "docID": docID,
        "start": start,
        "title": title,
        "end": end,
        "days": days,
        "createdAt": Timestamp.now().millisecondsSinceEpoch,
        "isEnabled": isEnabled,
      };
}
