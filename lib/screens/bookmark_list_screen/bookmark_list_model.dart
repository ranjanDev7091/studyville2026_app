import 'dart:convert';

class BookmarkListModel {
  final String? status;
  final String? message;
  final List<Datum>? data;

  BookmarkListModel({
    this.status,
    this.message,
    this.data,
  });

  factory BookmarkListModel.fromJson(Map<String, dynamic> json) => BookmarkListModel(
    status: json["STATUS"],
    message: json["MESSAGE"],
    data: json["DATA"] == null ? [] : List<Datum>.from(json["DATA"]!.map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "STATUS": status,
    "MESSAGE": message,
    "DATA": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Datum {
  final int? prActivityId;
  final String? prBook;
  final String? prTopicName;
  final String? prBanner;
  final String? prDuration;

  Datum({
    this.prActivityId,
    this.prBook,
    this.prTopicName,
    this.prBanner,
    this.prDuration,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    prActivityId: json["PR_ACTIVITY_ID"],
    prBook: json["PR_BOOK"],
    prTopicName: json["PR_TOPIC_NAME"],
    prBanner: json["PR_BANNER"],
    prDuration: json["PR_DURATION"],
  );

  Map<String, dynamic> toJson() => {
    "PR_ACTIVITY_ID": prActivityId,
    "PR_BOOK": prBook,
    "PR_TOPIC_NAME": prTopicName,
    "PR_BANNER": prBanner,
    "PR_DURATION": prDuration,
  };
}
