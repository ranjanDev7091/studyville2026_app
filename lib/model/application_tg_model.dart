// class ApplicationTg {
//   int? prId;
//   int? prBookId;
//   String? prName;
//   String? prIcon;
//   Pr? prCategory;
//   Pr? prClass;
//   Pr? prSubject;
//   String? prPackageUrl;
//   String? prOfflinePackage;
//
//   ApplicationTg({
//     this.prBookId,
//     this.prId,
//     this.prName,
//     this.prCategory,
//     this.prClass,
//     this.prSubject,
//     this.prPackageUrl,
//     this.prIcon,
//     this.prOfflinePackage,
//   });
//
// factory ApplicationTg.fromJson(Map<String, dynamic> json) => ApplicationTg(
//   prId: json["PR_ID"] ?? json["PR_CATEGORY_ID"],
//   prBookId: json["PR_BOOK_ID"] ?? json["PR_ID"],
//   prName: json["PR_NAME"] ?? "",
//   prIcon: json["PR_ICON"] ?? json["PR_URL"] ?? "",
//   prCategory: json["PR_CATEGORY"] == null ? null : Pr.fromJson(json["PR_CATEGORY"]),
//   prClass: json["PR_CLASS"] == null ? null : Pr.fromJson(json["PR_CLASS"]),
//   prSubject: json["PR_SUBJECT"] == null ? null : Pr.fromJson(json["PR_SUBJECT"]),
//   prPackageUrl: json["PR_PACKAGE_URL"],
//   prOfflinePackage: json["PR_OFFLINE_PACKAGE"],
// );
//
//   Map<String, dynamic> toJson() => {
//     "PR_ID": prId,
//     "PR_BOOK_ID": prBookId,
//     "PR_NAME": prName,
//     "PR_CATEGORY": prCategory?.toJson(),
//     "PR_CLASS": prClass?.toJson(),
//     "PR_SUBJECT": prSubject?.toJson(),
//     "PR_PACKAGE_URL": prPackageUrl,
//     "PR_OFFLINE_PACKAGE": prOfflinePackage,
//   };
// }
//
// class Pr {
//   int? prId;
//   String? prName;
//   String? prIcon;
//
//   Pr({this.prId, this.prName, this.prIcon});
//
//   factory Pr.fromJson(Map<String, dynamic> json) =>
//       Pr(prId: json["PR_ID"], prName: json["PR_NAME"], prIcon: json["PR_ICON"]);
//
//   Map<String, dynamic> toJson() => {
//     "PR_ID": prId,
//     "PR_NAME": prName,
//     "PR_ICON": prIcon,
//   };
// }


import '../screens/flash_card_list/flash_card_list_model.dart';

class ApplicationTg {

  int? prId;
  int? prBookId;
  String? prName;
  String? prIcon;

  Pr? prCategory;
  Pr? prClass;
  Pr? prSubject;

  String? prPackageUrl;
  String? prOfflinePackage;

  // ====================================
  // ADD THESE
  // ====================================

  bool? hasAnimation;
  bool? hasFlipbook;
  bool? hasTg;

  ApplicationTg({

    this.prBookId,
    this.prId,
    this.prName,
    this.prCategory,
    this.prClass,
    this.prSubject,
    this.prPackageUrl,
    this.prIcon,
    this.prOfflinePackage,

    // ==========================
    // ADD
    // ==========================

    this.hasAnimation,
    this.hasFlipbook,
    this.hasTg,
  });

  factory ApplicationTg.fromJson(
      Map<String, dynamic> json) =>

      ApplicationTg(

        prId:
        json["PR_ID"] ??
            json["PR_CATEGORY_ID"],

        prBookId:
        json["PR_BOOK_ID"] ??
            json["PR_ID"],

        prName:
        json["PR_NAME"] ?? "",

        prIcon:
        json["PR_ICON"] ??
            json["PR_URL"] ??
            "",

        prCategory:
        json["PR_CATEGORY"] == null

            ? null

            : Pr.fromJson(
            json["PR_CATEGORY"]),

        prClass:
        json["PR_CLASS"] == null

            ? null

            : Pr.fromJson(
            json["PR_CLASS"]),

        prSubject:
        json["PR_SUBJECT"] == null

            ? null

            : Pr.fromJson(
            json["PR_SUBJECT"]),

        prPackageUrl:
        json["PR_PACKAGE_URL"],

        prOfflinePackage:
        json["PR_OFFLINE_PACKAGE"],

        // ======================
        // DEFAULT
        // ======================

        hasAnimation: false,
        hasFlipbook: false,
        hasTg: false,
      );

  Map<String, dynamic> toJson() => {

    "PR_ID": prId,

    "PR_BOOK_ID": prBookId,

    "PR_NAME": prName,

    "PR_CATEGORY":
    prCategory?.toJson(),

    "PR_CLASS":
    prClass?.toJson(),

    "PR_SUBJECT":
    prSubject?.toJson(),

    "PR_PACKAGE_URL":
    prPackageUrl,

    "PR_OFFLINE_PACKAGE":
    prOfflinePackage,
  };
}