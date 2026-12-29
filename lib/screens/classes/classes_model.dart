class ClassDataModel {
  int? prClassId;
  String? prName;
  int? prSrialNo;
  String? prIcon;
  String? prDescription;
  int? prStatus;
  bool? prIsSync;
  DateTime? prCreatedAt;
  DateTime? prModifiedAt;

  ClassDataModel({
    this.prClassId,
    this.prName,
    this.prSrialNo,
    this.prIcon,
    this.prDescription,
    this.prStatus,
    this.prIsSync,
    this.prCreatedAt,
    this.prModifiedAt,
  });

  factory ClassDataModel.fromJson(Map<String, dynamic> json) => ClassDataModel(
    prClassId: json["PR_CLASS_ID"],
    prName: json["PR_NAME"],
    prSrialNo: json["PR_SRIAL_NO"],
    prIcon: json["PR_ICON"],
    prDescription: json["PR_DESCRIPTION"],
    prStatus: json["PR_STATUS"],
    prIsSync: json["PR_IS_SYNC"],
    prCreatedAt: json["PR_CREATED_AT"] == null ? null : DateTime.parse(json["PR_CREATED_AT"]),
    prModifiedAt: json["PR_MODIFIED_AT"] == null ? null : DateTime.parse(json["PR_MODIFIED_AT"]),
  );

  Map<String, dynamic> toJson() => {
    "PR_CLASS_ID": prClassId,
    "PR_NAME": prName,
    "PR_SRIAL_NO": prSrialNo,
    "PR_ICON": prIcon,
    "PR_DESCRIPTION": prDescription,
    "PR_STATUS": prStatus,
    "PR_IS_SYNC": prIsSync,
    "PR_CREATED_AT": prCreatedAt?.toIso8601String(),
    "PR_MODIFIED_AT": prModifiedAt?.toIso8601String(),
  };
}
