class CategoryModel {
  int? prCategoryId;
  String? prName;
  String? prIcon;
  String? prDescription;
  int? prStatus;
  bool? prIsSync;
  DateTime? prCreatedAt;
  DateTime? prModifiedAt;

  CategoryModel({this.prCategoryId, this.prName, this.prIcon});

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
    prCategoryId: json["PR_CATEGORY_ID"],
    prName: json["PR_NAME"],
    prIcon: json["PR_ICON"],
  );

  Map<String, dynamic> toJson() => {
    "PR_CATEGORY_ID": prCategoryId,
    "PR_NAME": prName,
    "PR_ICON": prIcon,
  };
}
