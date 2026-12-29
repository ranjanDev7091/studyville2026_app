class BookContentData {
  List<PrVideoDatum>? prVideoData;
  String? prEbookUrl;
  String? prActivityUrl;
  String? prTgUrl;
  Ccs? prcategory;
  Ccs? prSubject;
  Ccs? prClass;
  String? prTgPackage;
  bool? prAiIsActive;
  int? prNewPackageId;

  BookContentData({
    this.prVideoData,
    this.prEbookUrl,
    this.prActivityUrl,
    this.prTgUrl,
    this.prcategory,
    this.prClass,
    this.prSubject,
    this.prTgPackage,
    this.prAiIsActive,
    this.prNewPackageId
  });

  factory BookContentData.fromJson(Map<String, dynamic> json) =>
      BookContentData(
        prVideoData: json["PR_VIDEO_DATA"] == null
            ? []
            : List<PrVideoDatum>.from(
                json["PR_VIDEO_DATA"]!.map((x) => PrVideoDatum.fromJson(x)),
              ),

        prcategory: Ccs.fromJson(json["PR_CATEGORY"]),
        prClass: Ccs.fromJson(json["PR_CLASS"]),
        prSubject: Ccs.fromJson(json["PR_SUBJECT"]),

        prEbookUrl: json["PR_EBOOK_URL"],
        prActivityUrl: json["PR_ACTIVITY_URL"],
        prTgUrl: json["PR_TG_URL"],
        prTgPackage: json["PR_TG_PACKAGE"],
        prAiIsActive: json["PR_AI_IS_ACTIVE"] == true,
        prNewPackageId: json["PR_NEW_PACKAGE_ID"],

      );

  Map<String, dynamic> toJson() => {
    "PR_VIDEO_DATA": prVideoData == null
        ? []
        : List<dynamic>.from(prVideoData!.map((x) => x.toJson())),
    "PR_EBOOK_URL": prEbookUrl,
    "PR_ACTIVITY_URL": prActivityUrl,
    "PR_TG_URL": prTgUrl,
    "PR_AI_IS_ACTIVE": prAiIsActive,
  };
}

class PrVideoDatum {
  String? prPart;
  String? prTitle;
  String? prVideoType;
  String? prVideoUrl;
  bool? prIsWatched;
  bool? prISFavorite;
  int? prID;

  PrVideoDatum({
    this.prPart,
    this.prTitle,
    this.prVideoType,
    this.prVideoUrl,
    this.prIsWatched,
    this.prISFavorite,
    this.prID,
  });

  factory PrVideoDatum.fromJson(Map<String, dynamic> json) => PrVideoDatum(
    prPart: json["PR_PART"],
    prTitle: json["PR_TITLE"],
    prVideoType: json["PR_VIDEO_TYPE"]!,
    prVideoUrl: json["PR_VIDEO_URL"],
    prIsWatched: json["PR_IS_WATCHED"],
    prISFavorite: json["PR_IS_FAVORITE"],
    prID: json["PR_ID"],
  );

  Map<String, dynamic> toJson() => {
    "PR_PART": prPart,
    "PR_TITLE": prTitle,
    "PR_VIDEO_TYPE": prVideoType,
    "PR_VIDEO_URL": prVideoUrl,
    "PR_IS_WATCHED": prIsWatched,
    "PR_IS_FAVORITE": prISFavorite,
    "PR_ID": prID,
  };
}

class Ccs {
  int? prId;
  String? prName;
  String? prIcon;

  Ccs({this.prId, this.prName, this.prIcon});

  factory Ccs.fromJson(Map<String, dynamic> json) => Ccs(
    prId: json["PR_ID"],
    prName: json["PR_NAME"],
    prIcon: json["PR_ICON"],
  );

  Map<String, dynamic> toJson() => {
    "PR_ID": prId,
    "PR_NAME": prName,
    "PR_ICON": prIcon,
  };
}
