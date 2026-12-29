class ChapterListModel {
  String? status;
  String? message;
  List<Datum>? data;

  ChapterListModel({
    this.status,
    this.message,
    this.data,
  });

  factory ChapterListModel.fromJson(Map<String, dynamic> json) =>
      ChapterListModel(
        status: json["STATUS"],
        message: json["MESSAGE"],
        data: json["DATA"] == null
            ? []
            : List<Datum>.from(json["DATA"]!.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "STATUS": status,
        "MESSAGE": message,
        "DATA": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Datum {
  int? prChapterId;
  String? prName;
  int? prPageNo;
  String? prVideoUrl;

  Datum({
    this.prChapterId,
    this.prName,
    this.prPageNo,
    this.prVideoUrl,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        prChapterId: json["PR_CHAPTER_ID"],
        prName: json["PR_NAME"],
        prPageNo: json["PR_PAGE_NO"],
        prVideoUrl: json["PR_VIDEO_URL"],
      );

  Map<String, dynamic> toJson() => {
        "PR_CHAPTER_ID": prChapterId,
        "PR_NAME": prName,
        "PR_PAGE_NO": prPageNo,
        "PR_VIDEO_URL": prVideoUrl,
      };
}
