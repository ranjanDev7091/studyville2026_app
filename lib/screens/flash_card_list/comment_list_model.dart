class CommentListModel {
  String? status;
  String? message;
  List<Datum>? data;

  CommentListModel({
    this.status,
    this.message,
    this.data,
  });

  factory CommentListModel.fromJson(Map<String, dynamic> json) =>
      CommentListModel(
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
  int? prCommentId;
  int? prPageNo;
  String? prRemarks;

  Datum({
    this.prCommentId,
    this.prPageNo,
    this.prRemarks,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        prCommentId: json["PR_COMMENT_ID"],
        prPageNo: json["PR_PAGE_NO"],
        prRemarks: json["PR_REMARKS"],
      );

  Map<String, dynamic> toJson() => {
        "PR_COMMENT_ID": prCommentId,
        "PR_PAGE_NO": prPageNo,
        "PR_REMARKS": prRemarks,
      };
}
