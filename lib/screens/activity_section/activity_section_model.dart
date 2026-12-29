import 'dart:convert';

import 'package:get/get_rx/src/rx_types/rx_types.dart';

class BookActivityModel {
  final String? status;
  final String? message;
  final Data? data;

  BookActivityModel({
    this.status,
    this.message,
    this.data,
  });

  factory BookActivityModel.fromJson(Map<String, dynamic> json) => BookActivityModel(
    status: json["STATUS"],
    message: json["MESSAGE"],
    data: json["DATA"] == null ? null : Data.fromJson(json["DATA"]),
  );

  Map<String, dynamic> toJson() => {
    "STATUS": status,
    "MESSAGE": message,
    "DATA": data?.toJson(),
  };
}

class Data {
  final int? prBookId;
  final String? prCategory;
  final String? prClass;
  final String? prSubject;
  final String? prName;
  final String? prActivityBanner;
  final String? prActivityIntroduction;
  final List<PrActivity>? prActivities;

  Data({
    this.prBookId,
    this.prCategory,
    this.prClass,
    this.prSubject,
    this.prName,
    this.prActivityBanner,
    this.prActivityIntroduction,
    this.prActivities,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    prBookId: json["PR_BOOK_ID"],
    prCategory: json["PR_CATEGORY"],
    prClass: json["PR_CLASS"],
    prSubject: json["PR_SUBJECT"],
    prName: json["PR_NAME"],
    prActivityBanner: json["PR_ACTIVITY_BANNER"],
    prActivityIntroduction: json["PR_ACTIVITY_INTRODUCTION "],
    prActivities: json["PR_ACTIVITIES"] == null ? [] : List<PrActivity>.from(json["PR_ACTIVITIES"]!.map((x) => PrActivity.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "PR_BOOK_ID": prBookId,
    "PR_CATEGORY": prCategory,
    "PR_CLASS": prClass,
    "PR_SUBJECT": prSubject,
    "PR_NAME": prName,
    "PR_ACTIVITY_BANNER": prActivityBanner,
    "PR_ACTIVITY_INTRODUCTION ": prActivityIntroduction,
    "PR_ACTIVITIES": prActivities == null ? [] : List<dynamic>.from(prActivities!.map((x) => x.toJson())),
  };
}

class PrActivity {
  final int? prActivityId;
  final String? prTopicName;
  final String? prBanner;
  final String? prDuration;
  RxBool prIsBookmarked;
  final List<PrPage>? prPages;

  PrActivity({
    this.prActivityId,
    this.prTopicName,
    this.prBanner,
    this.prDuration,
    this.prPages,
    bool? prIsBookmarked,
  }) : prIsBookmarked = (prIsBookmarked ?? false).obs;

  factory PrActivity.fromJson(Map<String, dynamic> json) => PrActivity(
    prActivityId: json["PR_ACTIVITY_ID"],
    prTopicName: json["PR_TOPIC_NAME"],
    prBanner: json["PR_BANNER"],
    prDuration: json["PR_DURATION"],
    prIsBookmarked: json["PR_IS_BOOKMARKED"],
    prPages: json["PR_PAGES"] == null ? [] : List<PrPage>.from(json["PR_PAGES"]!.map((x) => PrPage.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "PR_ACTIVITY_ID": prActivityId,
    "PR_TOPIC_NAME": prTopicName,
    "PR_BANNER": prBanner,
    "PR_DURATION": prDuration,
    "PR_IS_BOOKMARKED": prIsBookmarked,
    "PR_PAGES": prPages == null ? [] : List<dynamic>.from(prPages!.map((x) => x.toJson())),
  };
}

class PrPage {
  final String? prPageUrl;

  PrPage({
    this.prPageUrl,
  });

  factory PrPage.fromJson(Map<String, dynamic> json) => PrPage(
    prPageUrl: json["PR_PAGE_URL"],
  );

  Map<String, dynamic> toJson() => {
    "PR_PAGE_URL": prPageUrl,
  };
}
