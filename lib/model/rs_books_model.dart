class BooksData {
  int? prID;
  int? prBookId;
  String? prName;
  String? prURL;
  String? prThumbURL;
  bool? prIsFav;

  BooksData({
    this.prBookId,
    this.prID,
    this.prName,
    this.prURL,
    this.prIsFav,
    this.prThumbURL,
  });

factory BooksData.fromJson(Map<String, dynamic> json) => BooksData(
  prID: json["PR_ID"] ?? json["PR_BOOK_ID"] ?? 0,
  prBookId: json["PR_BOOK_ID"] ?? json["PR_ID"] ?? 0,
  prName: json["PR_NAME"] ?? "",
  prURL: json["PR_URL"] ?? json["PR_ICON"] ?? "",
  prThumbURL: json["PR_THUMBNAIL_URL"] ?? "",
  prIsFav: json["PR_IS_FAVORITE"] ?? false,
);

  Map<String, dynamic> toJson() => {
    "PR_ID": prID,
    "PR_BOOK_ID": prBookId,
    "PR_NAME": prName,
    "PR_ICON": prURL,
    "PR_THUMBNAIL_URL": prThumbURL,
    "PR_IS_FAVORITE": prIsFav,
  };
}
