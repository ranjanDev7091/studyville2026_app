

import 'package:get/get_rx/src/rx_types/rx_types.dart';

import '../../model/rs_books_model.dart';

class StudyVilleRecentModel {
  List<BooksData>? prPdfData;
  List<BooksData>? prVodeoData;
  List<BooksData>? recentBooks;

  StudyVilleRecentModel({this.prPdfData, this.prVodeoData, this.recentBooks});

  factory StudyVilleRecentModel.fromJson(Map<String, dynamic> json) =>
      StudyVilleRecentModel(
        prPdfData: json["PR_PDF_DATA"] == null
            ? []
            : List<BooksData>.from(
                json["PR_PDF_DATA"]!.map((x) => BooksData.fromJson(x)),
              ),
        prVodeoData: json["PR_VODEO_DATA"] == null
            ? []
            : List<BooksData>.from(
                json["PR_VODEO_DATA"]!.map((x) => BooksData.fromJson(x)),
              ),
        recentBooks: json["PR_BOOK_DATA"] == null
            ? []
            : List<BooksData>.from(
                json["PR_BOOK_DATA"]!.map((x) => BooksData.fromJson(x)),
              ),
      );

  Map<String, dynamic> toJson() => {
    "PR_PDF_DATA": prPdfData == null
        ? []
        : List<dynamic>.from(prPdfData!.map((x) => x.toJson())),
    "PR_VODEO_DATA": prVodeoData == null
        ? []
        : List<dynamic>.from(prVodeoData!.map((x) => x.toJson())),
  };
}

class PrPdfDatum {
  int? prPdfId;
  Pr? prCategory;
  PrBook? prBook;
  String? prName;
  String? prPdfFile;
  String? prDescription;
  String? prType;
  bool? prIsFlash;
  int? prStatus;
  DateTime? prCreatedAt;
  DateTime? prModifiedAt;

  PrPdfDatum({
    this.prPdfId,
    this.prCategory,
    this.prBook,
    this.prName,
    this.prPdfFile,
    this.prDescription,
    this.prType,
    this.prIsFlash,
    this.prStatus,
    this.prCreatedAt,
    this.prModifiedAt,
  });

  factory PrPdfDatum.fromJson(Map<String, dynamic> json) => PrPdfDatum(
    prPdfId: json["PR_PDF_ID"],
    prCategory: json["PR_CATEGORY"] == null
        ? null
        : Pr.fromJson(json["PR_CATEGORY"]),
    prBook: json["PR_BOOK"] == null ? null : PrBook.fromJson(json["PR_BOOK"]),
    prName: json["PR_NAME"],
    prPdfFile: json["PR_PDF_FILE"],
    prDescription: json["PR_DESCRIPTION"],
    prType: json["PR_TYPE"],
    prIsFlash: json["PR_IS_FLASH"],
    prStatus: json["PR_STATUS"],
    prCreatedAt: json["PR_CREATED_AT"] == null
        ? null
        : DateTime.parse(json["PR_CREATED_AT"]),
    prModifiedAt: json["PR_MODIFIED_AT"] == null
        ? null
        : DateTime.parse(json["PR_MODIFIED_AT"]),
  );

  Map<String, dynamic> toJson() => {
    "PR_PDF_ID": prPdfId,
    "PR_CATEGORY": prCategory?.toJson(),
    "PR_BOOK": prBook?.toJson(),
    "PR_NAME": prName,
    "PR_PDF_FILE": prPdfFile,
    "PR_DESCRIPTION": prDescription,
    "PR_TYPE": prType,
    "PR_IS_FLASH": prIsFlash,
    "PR_STATUS": prStatus,
    "PR_CREATED_AT": prCreatedAt?.toIso8601String(),
    "PR_MODIFIED_AT": prModifiedAt?.toIso8601String(),
  };
}

class PrBook {
  int? prBookId;
  Pr? prClass;
  Pr? prSubject;
  String? prName;
  String? prCode;
  String? prIcon;
  String? prDescription;
  int? prStatus;
  DateTime? prCreatedAt;
  DateTime? prModifiedAt;

  PrBook({
    this.prBookId,
    this.prClass,
    this.prSubject,
    this.prName,
    this.prCode,
    this.prIcon,
    this.prDescription,
    this.prStatus,
    this.prCreatedAt,
    this.prModifiedAt,
  });

  factory PrBook.fromJson(Map<String, dynamic> json) => PrBook(
    prBookId: json["PR_BOOK_ID"],
    prClass: json["PR_CLASS"] == null ? null : Pr.fromJson(json["PR_CLASS"]),
    prSubject: json["PR_SUBJECT"] == null
        ? null
        : Pr.fromJson(json["PR_SUBJECT"]),
    prName: json["PR_NAME"],
    prCode: json["PR_CODE"],
    prIcon: json["PR_ICON"],
    prDescription: json["PR_DESCRIPTION"],
    prStatus: json["PR_STATUS"],
    prCreatedAt: json["PR_CREATED_AT"] == null
        ? null
        : DateTime.parse(json["PR_CREATED_AT"]),
    prModifiedAt: json["PR_MODIFIED_AT"] == null
        ? null
        : DateTime.parse(json["PR_MODIFIED_AT"]),
  );

  Map<String, dynamic> toJson() => {
    "PR_BOOK_ID": prBookId,
    "PR_CLASS": prClass?.toJson(),
    "PR_SUBJECT": prSubject?.toJson(),
    "PR_NAME": prName,
    "PR_CODE": prCode,
    "PR_ICON": prIcon,
    "PR_DESCRIPTION": prDescription,
    "PR_STATUS": prStatus,
    "PR_CREATED_AT": prCreatedAt?.toIso8601String(),
    "PR_MODIFIED_AT": prModifiedAt?.toIso8601String(),
  };
}

class Pr {
  int? prClassId;
  String? prName;
  String? prCode;
  String? prIcon;
  String? prDescription;
  int? prStatus;
  DateTime? prCreatedAt;
  DateTime? prModifiedAt;
  int? prSubjectId;
  int? prCategoryId;
  int? prChapterId;
  int? prBook;
  int? prTopicId;
  int? prChapter;

  Pr({
    this.prClassId,
    this.prName,
    this.prCode,
    this.prIcon,
    this.prDescription,
    this.prStatus,
    this.prCreatedAt,
    this.prModifiedAt,
    this.prSubjectId,
    this.prCategoryId,
    this.prChapterId,
    this.prBook,
    this.prTopicId,
    this.prChapter,
  });

  factory Pr.fromJson(Map<String, dynamic> json) => Pr(
    prClassId: json["PR_CLASS_ID"],
    prName: json["PR_NAME"],
    prCode: json["PR_CODE"],
    prIcon: json["PR_ICON"],
    prDescription: json["PR_DESCRIPTION"],
    prStatus: json["PR_STATUS"],
    prCreatedAt: json["PR_CREATED_AT"] == null
        ? null
        : DateTime.parse(json["PR_CREATED_AT"]),
    prModifiedAt: json["PR_MODIFIED_AT"] == null
        ? null
        : DateTime.parse(json["PR_MODIFIED_AT"]),
    prSubjectId: json["PR_SUBJECT_ID"],
    prCategoryId: json["PR_CATEGORY_ID"],
    prChapterId: json["PR_CHAPTER_ID"],
    prBook: json["PR_BOOK"],
    prTopicId: json["PR_TOPIC_ID"],
    prChapter: json["PR_CHAPTER"],
  );

  Map<String, dynamic> toJson() => {
    "PR_CLASS_ID": prClassId,
    "PR_NAME": prName,
    "PR_CODE": prCode,
    "PR_ICON": prIconValues.reverse[prIcon],
    "PR_DESCRIPTION": prDescription,
    "PR_STATUS": prStatus,
    "PR_CREATED_AT": prCreatedAt?.toIso8601String(),
    "PR_MODIFIED_AT": prModifiedAt?.toIso8601String(),
    "PR_SUBJECT_ID": prSubjectId,
    "PR_CATEGORY_ID": prCategoryId,
    "PR_CHAPTER_ID": prChapterId,
    "PR_BOOK": prBook,
    "PR_TOPIC_ID": prTopicId,
    "PR_CHAPTER": prChapter,
  };
}

enum PrIcon {
  EMPTY,
  MEDIA_DEFAULT_IMG_PNG,
  MEDIA_FILE_DATA_TEXTBOOK_G_E6_JX3_Y_JPG,
}

final prIconValues = EnumValues({
  "": PrIcon.EMPTY,
  "/media/default-img.png": PrIcon.MEDIA_DEFAULT_IMG_PNG,
  "/media/file-data/textbook_gE6Jx3Y.jpg":
      PrIcon.MEDIA_FILE_DATA_TEXTBOOK_G_E6_JX3_Y_JPG,
});

class PrVodeoDatum {
  int? prVideoId;
  Pr? prCategory;
  PrBook? prBook;
  Pr? prChapter;
  Pr? prTopic;
  String? prName;
  String? prVideoUrl;
  String? prDescription;
  String? prType;
  String? prIcon;
  int? prStatus;
  RxBool prIsFav;
  DateTime? prCreatedAt;
  DateTime? prModifiedAt;

  PrVodeoDatum({
    this.prVideoId,
    this.prCategory,
    this.prBook,
    this.prChapter,
    this.prTopic,
    this.prName,
    this.prVideoUrl,
    this.prDescription,
    this.prType,
    this.prIcon,
    bool? prIsFav,
    this.prStatus,
    this.prCreatedAt,
    this.prModifiedAt,
  }) : prIsFav = (prIsFav ?? false).obs;

  factory PrVodeoDatum.fromJson(Map<String, dynamic> json) => PrVodeoDatum(
    prVideoId: json["PR_VIDEO_ID"],
    prCategory: json["PR_CATEGORY"] == null
        ? null
        : Pr.fromJson(json["PR_CATEGORY"]),
    prBook: json["PR_BOOK"] == null ? null : PrBook.fromJson(json["PR_BOOK"]),
    prChapter: json["PR_CHAPTER"] == null
        ? null
        : Pr.fromJson(json["PR_CHAPTER"]),
    prTopic: json["PR_TOPIC"] == null ? null : Pr.fromJson(json["PR_TOPIC"]),
    prName: json["PR_NAME"],
    prVideoUrl: json["PR_VIDEO_URL"],
    prDescription: json["PR_DESCRIPTION"],
    prType: json["PR_TYPE"],
    prIsFav: json["PR_IS_FAVORITE"] ?? false,
    prIcon: json["PR_ICON"],
    prStatus: json["PR_STATUS"],
    prCreatedAt: json["PR_CREATED_AT"] == null
        ? null
        : DateTime.parse(json["PR_CREATED_AT"]),
    prModifiedAt: json["PR_MODIFIED_AT"] == null
        ? null
        : DateTime.parse(json["PR_MODIFIED_AT"]),
  );

  Map<String, dynamic> toJson() => {
    "PR_VIDEO_ID": prVideoId,
    "PR_CATEGORY": prCategory?.toJson(),
    "PR_BOOK": prBook?.toJson(),
    "PR_CHAPTER": prChapter?.toJson(),
    "PR_TOPIC": prTopic?.toJson(),
    "PR_NAME": prName,
    "PR_VIDEO_URL": prVideoUrl,
    "PR_DESCRIPTION": prDescription,
    "PR_TYPE": prType,
    "PR_ICON": prIcon,
    "PR_STATUS": prStatus,
    "PR_CREATED_AT": prCreatedAt?.toIso8601String(),
    "PR_MODIFIED_AT": prModifiedAt?.toIso8601String(),
  };
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}

class PrR {
  int? prCategoryId;
  String? prName;
  String? prIcon;
  String? prDescription;
  int? prStatus;
  DateTime? prCreatedAt;
  DateTime? prModifiedAt;
  int? prClassId;
  int? prSrialNo;
  int? prSubjectId;

  PrR({
    this.prCategoryId,
    this.prName,
    this.prIcon,
    this.prDescription,
    this.prStatus,
    this.prCreatedAt,
    this.prModifiedAt,
    this.prClassId,
    this.prSrialNo,
    this.prSubjectId,
  });

  factory PrR.fromJson(Map<String, dynamic> json) => PrR(
    prCategoryId: json["PR_CATEGORY_ID"],
    prName: json["PR_NAME"],
    prIcon: json["PR_ICON"],
    prDescription: json["PR_DESCRIPTION"],
    prStatus: json["PR_STATUS"],
    prCreatedAt: json["PR_CREATED_AT"] == null
        ? null
        : DateTime.parse(json["PR_CREATED_AT"]),
    prModifiedAt: json["PR_MODIFIED_AT"] == null
        ? null
        : DateTime.parse(json["PR_MODIFIED_AT"]),
    prClassId: json["PR_CLASS_ID"],
    prSrialNo: json["PR_SRIAL_NO"],
    prSubjectId: json["PR_SUBJECT_ID"],
  );

  Map<String, dynamic> toJson() => {
    "PR_CATEGORY_ID": prCategoryId,
    "PR_NAME": prName,
    "PR_ICON": prIcon,
    "PR_DESCRIPTION": prDescription,
    "PR_STATUS": prStatus,
    "PR_CREATED_AT": prCreatedAt?.toIso8601String(),
    "PR_MODIFIED_AT": prModifiedAt?.toIso8601String(),
    "PR_CLASS_ID": prClassId,
    "PR_SRIAL_NO": prSrialNo,
    "PR_SUBJECT_ID": prSubjectId,
  };
}

class UserProfileGet {
  int? prUserId;
  PrSchool? prSchool;
  PrDepartment? prDepartment;
  PrDesignation? prDesignation;
  String? prName;
  String? prCode;
  String? prEmail;
  String? prPhone;
  String? prPassword;
  String? prDob;
  String? prGender;
  String? prAddress;
  String? prState;
  String? prPincode;
  String? prSaltKey;
  String? prToken;
  String? prFcmKey;
  String? prProfilePic;
  String? prAboutMe;
  int? prStatus;
  DateTime? prCreatedAt;
  DateTime? prModifiedAt;

  UserProfileGet({
    this.prUserId,
    this.prSchool,
    this.prDepartment,
    this.prDesignation,
    this.prName,
    this.prCode,
    this.prEmail,
    this.prPhone,
    this.prPassword,
    this.prDob,
    this.prGender,
    this.prAddress,
    this.prState,
    this.prPincode,
    this.prSaltKey,
    this.prToken,
    this.prFcmKey,
    this.prProfilePic,
    this.prAboutMe,
    this.prStatus,
    this.prCreatedAt,
    this.prModifiedAt,
  });

  factory UserProfileGet.fromJson(Map<String, dynamic> json) => UserProfileGet(
    prUserId: json["PR_USER_ID"],
    prSchool: json["PR_SCHOOL"] == null
        ? null
        : PrSchool.fromJson(json["PR_SCHOOL"]),
    prDepartment: json["PR_DEPARTMENT"] == null
        ? null
        : PrDepartment.fromJson(json["PR_DEPARTMENT"]),
    prDesignation: json["PR_DESIGNATION"] == null
        ? null
        : PrDesignation.fromJson(json["PR_DESIGNATION"]),
    prName: json["PR_NAME"],
    prCode: json["PR_CODE"],
    prEmail: json["PR_EMAIL"],
    prPhone: json["PR_PHONE"],
    prPassword: json["PR_PASSWORD"],
    prDob: json["PR_DOB"],
    prGender: json["PR_GENDER"],
    prAddress: json["PR_ADDRESS"],
    prState: json["PR_STATE"],
    prPincode: json["PR_PINCODE"],
    prSaltKey: json["PR_SALT_KEY"],
    prToken: json["PR_TOKEN"],
    prFcmKey: json["PR_FCM_KEY"],
    prProfilePic: json["PR_PROFILE_PIC"],
    prAboutMe: json["PR_ABOUT_ME"],
    prStatus: json["PR_STATUS"],
    prCreatedAt: json["PR_CREATED_AT"] == null
        ? null
        : DateTime.parse(json["PR_CREATED_AT"]),
    prModifiedAt: json["PR_MODIFIED_AT"] == null
        ? null
        : DateTime.parse(json["PR_MODIFIED_AT"]),
  );

  Map<String, dynamic> toJson() => {
    "PR_USER_ID": prUserId,
    "PR_SCHOOL": prSchool?.toJson(),
    "PR_DEPARTMENT": prDepartment?.toJson(),
    "PR_DESIGNATION": prDesignation?.toJson(),
    "PR_NAME": prName,
    "PR_CODE": prCode,
    "PR_EMAIL": prEmail,
    "PR_PHONE": prPhone,
    "PR_PASSWORD": prPassword,
    "PR_DOB": prDob,
    "PR_GENDER": prGender,
    "PR_ADDRESS": prAddress,
    "PR_STATE": prState,
    "PR_PINCODE": prPincode,
    "PR_SALT_KEY": prSaltKey,
    "PR_TOKEN": prToken,
    "PR_FCM_KEY": prFcmKey,
    "PR_PROFILE_PIC": prProfilePic,
    "PR_ABOUT_ME": prAboutMe,
    "PR_STATUS": prStatus,
    "PR_CREATED_AT": prCreatedAt?.toIso8601String(),
    "PR_MODIFIED_AT": prModifiedAt?.toIso8601String(),
  };
}

class PrDepartment {
  int? prDepartmentId;
  String? prName;
  String? prDesicription;
  int? prStatus;
  DateTime? prCreatedAt;
  DateTime? prModifiedAt;

  PrDepartment({
    this.prDepartmentId,
    this.prName,
    this.prDesicription,
    this.prStatus,
    this.prCreatedAt,
    this.prModifiedAt,
  });

  factory PrDepartment.fromJson(Map<String, dynamic> json) => PrDepartment(
    prDepartmentId: json["PR_DEPARTMENT_ID"],
    prName: json["PR_NAME"],
    prDesicription: json["PR_DESICRIPTION"],
    prStatus: json["PR_STATUS"],
    prCreatedAt: json["PR_CREATED_AT"] == null
        ? null
        : DateTime.parse(json["PR_CREATED_AT"]),
    prModifiedAt: json["PR_MODIFIED_AT"] == null
        ? null
        : DateTime.parse(json["PR_MODIFIED_AT"]),
  );

  Map<String, dynamic> toJson() => {
    "PR_DEPARTMENT_ID": prDepartmentId,
    "PR_NAME": prName,
    "PR_DESICRIPTION": prDesicription,
    "PR_STATUS": prStatus,
    "PR_CREATED_AT": prCreatedAt?.toIso8601String(),
    "PR_MODIFIED_AT": prModifiedAt?.toIso8601String(),
  };
}

class PrDesignation {
  int? prDesignationId;
  String? prName;
  String? prDescription;
  int? prStatus;
  DateTime? prCreatedAt;
  DateTime? prModifiedAt;
  int? prDepartment;

  PrDesignation({
    this.prDesignationId,
    this.prName,
    this.prDescription,
    this.prStatus,
    this.prCreatedAt,
    this.prModifiedAt,
    this.prDepartment,
  });

  factory PrDesignation.fromJson(Map<String, dynamic> json) => PrDesignation(
    prDesignationId: json["PR_DESIGNATION_ID"],
    prName: json["PR_NAME"],
    prDescription: json["PR_DESCRIPTION"],
    prStatus: json["PR_STATUS"],
    prCreatedAt: json["PR_CREATED_AT"] == null
        ? null
        : DateTime.parse(json["PR_CREATED_AT"]),
    prModifiedAt: json["PR_MODIFIED_AT"] == null
        ? null
        : DateTime.parse(json["PR_MODIFIED_AT"]),
    prDepartment: json["PR_DEPARTMENT"],
  );

  Map<String, dynamic> toJson() => {
    "PR_DESIGNATION_ID": prDesignationId,
    "PR_NAME": prName,
    "PR_DESCRIPTION": prDescription,
    "PR_STATUS": prStatus,
    "PR_CREATED_AT": prCreatedAt?.toIso8601String(),
    "PR_MODIFIED_AT": prModifiedAt?.toIso8601String(),
    "PR_DEPARTMENT": prDepartment,
  };
}

class PrSchool {
  int? prSchoolId;
  String? prName;
  String? prCode;
  String? prEmail;
  String? prPhone;
  String? prAddress;
  String? prCountry;
  String? prState;
  String? prCity;
  String? prPincode;
  String? prOwnerName;
  String? prOwnerEmail;
  String? prOwnerPhone;
  String? prGstNo;
  String? prCinNo;
  String? prEsiNo;
  String? prUanNo;
  String? prBankName;
  String? prBranchName;
  String? prAccountType;
  String? prAccountNo;
  String? prIfscCode;
  String? prToken;
  String? prLogo;
  String? prDescription;
  int? prStatus;
  DateTime? prCreatedAt;
  DateTime? prModifiedAt;

  PrSchool({
    this.prSchoolId,
    this.prName,
    this.prCode,
    this.prEmail,
    this.prPhone,
    this.prAddress,
    this.prCountry,
    this.prState,
    this.prCity,
    this.prPincode,
    this.prOwnerName,
    this.prOwnerEmail,
    this.prOwnerPhone,
    this.prGstNo,
    this.prCinNo,
    this.prEsiNo,
    this.prUanNo,
    this.prBankName,
    this.prBranchName,
    this.prAccountType,
    this.prAccountNo,
    this.prIfscCode,
    this.prToken,
    this.prLogo,
    this.prDescription,
    this.prStatus,
    this.prCreatedAt,
    this.prModifiedAt,
  });

  factory PrSchool.fromJson(Map<String, dynamic> json) => PrSchool(
    prSchoolId: json["PR_SCHOOL_ID"],
    prName: json["PR_NAME"],
    prCode: json["PR_CODE"],
    prEmail: json["PR_EMAIL"],
    prPhone: json["PR_PHONE"],
    prAddress: json["PR_ADDRESS"],
    prCountry: json["PR_COUNTRY"],
    prState: json["PR_STATE"],
    prCity: json["PR_CITY"],
    prPincode: json["PR_PINCODE"],
    prOwnerName: json["PR_OWNER_NAME"],
    prOwnerEmail: json["PR_OWNER_EMAIL"],
    prOwnerPhone: json["PR_OWNER_PHONE"],
    prGstNo: json["PR_GST_NO"],
    prCinNo: json["PR_CIN_NO"],
    prEsiNo: json["PR_ESI_NO"],
    prUanNo: json["PR_UAN_NO"],
    prBankName: json["PR_BANK_NAME"],
    prBranchName: json["PR_BRANCH_NAME"],
    prAccountType: json["PR_ACCOUNT_TYPE"],
    prAccountNo: json["PR_ACCOUNT_NO"],
    prIfscCode: json["PR_IFSC_CODE"],
    prToken: json["PR_TOKEN"],
    prLogo: json["PR_LOGO"],
    prDescription: json["PR_DESCRIPTION"],
    prStatus: json["PR_STATUS"],
    prCreatedAt: json["PR_CREATED_AT"] == null
        ? null
        : DateTime.parse(json["PR_CREATED_AT"]),
    prModifiedAt: json["PR_MODIFIED_AT"] == null
        ? null
        : DateTime.parse(json["PR_MODIFIED_AT"]),
  );

  Map<String, dynamic> toJson() => {
    "PR_SCHOOL_ID": prSchoolId,
    "PR_NAME": prName,
    "PR_CODE": prCode,
    "PR_EMAIL": prEmail,
    "PR_PHONE": prPhone,
    "PR_ADDRESS": prAddress,
    "PR_COUNTRY": prCountry,
    "PR_STATE": prState,
    "PR_CITY": prCity,
    "PR_PINCODE": prPincode,
    "PR_OWNER_NAME": prOwnerName,
    "PR_OWNER_EMAIL": prOwnerEmail,
    "PR_OWNER_PHONE": prOwnerPhone,
    "PR_GST_NO": prGstNo,
    "PR_CIN_NO": prCinNo,
    "PR_ESI_NO": prEsiNo,
    "PR_UAN_NO": prUanNo,
    "PR_BANK_NAME": prBankName,
    "PR_BRANCH_NAME": prBranchName,
    "PR_ACCOUNT_TYPE": prAccountType,
    "PR_ACCOUNT_NO": prAccountNo,
    "PR_IFSC_CODE": prIfscCode,
    "PR_TOKEN": prToken,
    "PR_LOGO": prLogo,
    "PR_DESCRIPTION": prDescription,
    "PR_STATUS": prStatus,
    "PR_CREATED_AT": prCreatedAt?.toIso8601String(),
    "PR_MODIFIED_AT": prModifiedAt?.toIso8601String(),
  };
}

class ScannQr {
  String? videoUrl;
  String? title;

  String? subTitle;
  int? bookId;
  int? categoryID;

  factory ScannQr.fromJson(Map<String, dynamic> json) => ScannQr(
    bookId: json["PR_BOOK_ID"] ?? 0,
    categoryID: json["PR_CATEGORY"] ?? 0,
    title: json["PR_NAME"] ?? "",
    subTitle: json["PR_ICON"] ?? "",
  );

  ScannQr({
    this.title = "Demo",
    this.videoUrl = "https://youtu.be/BjVgTeYmrj8",
    this.subTitle = "Description",
    this.bookId = 1,
    this.categoryID = 1,
  });
}
