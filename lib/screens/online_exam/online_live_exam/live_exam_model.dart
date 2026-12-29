class ResultDataWithPaperModel {
  List<PrRank>? prRanks;
  PrUserData? prUserData;

  ResultDataWithPaperModel({
    this.prRanks,
    this.prUserData,
  });

  factory ResultDataWithPaperModel.fromJson(Map<String, dynamic> json) =>
      ResultDataWithPaperModel(
        prRanks: json["PR_RANKS"] == null
            ? []
            : List<PrRank>.from(
                json["PR_RANKS"]!.map((x) => PrRank.fromJson(x))),
        prUserData: json["PR_USER_DATA"] == null
            ? null
            : PrUserData.fromJson(json["PR_USER_DATA"]),
      );

  Map<String, dynamic> toJson() => {
        "PR_RANKS": prRanks == null
            ? []
            : List<dynamic>.from(prRanks!.map((x) => x.toJson())),
        "PR_USER_DATA": prUserData?.toJson(),
      };
}

class PrRank {
  int? prUserId;
  int? prTestDataId;
  String? prName;
  int? prRank;
  int? prMarks;

  PrRank({
    this.prUserId,
    this.prTestDataId,
    this.prName,
    this.prRank,
    this.prMarks,
  });

  factory PrRank.fromJson(Map<String, dynamic> json) => PrRank(
        prUserId: json["PR_USER_ID"],
        prTestDataId: json["PR_TEST_DATA_ID"],
        prName: json["PR_NAME"],
        prRank: json["PR_RANK"],
        prMarks: json["PR_MARKS"],
      );

  Map<String, dynamic> toJson() => {
        "PR_USER_ID": prUserId,
        "PR_TEST_DATA_ID": prTestDataId,
        "PR_NAME": prName,
        "PR_RANK": prRank,
        "PR_MARKS": prMarks,
      };
}

class PrUserData {
  int? prRank;
  PrResultData? prResultData;

  PrUserData({
    this.prRank,
    this.prResultData,
  });

  factory PrUserData.fromJson(Map<String, dynamic> json) => PrUserData(
        prRank: json["PR_RANK"],
        prResultData: json["PR_RESULT_DATA"] == null
            ? null
            : PrResultData.fromJson(json["PR_RESULT_DATA"]),
      );

  Map<String, dynamic> toJson() => {
        "PR_RANK": prRank,
        "PR_RESULT_DATA": prResultData?.toJson(),
      };
}

class PrResultData {
  int? prTestDataId;
  PrUser? prUser;
  PrTestPaper? prTestPaper;
  int? prAttempted;
  int? prUnattempted;
  int? prTotalMarks;
  int? prTotalCurrect;
  int? prTotalIncurrect;
  String? prTimeLeft;
  String? prReview;
  int? prStatus;
  dynamic prCreatedAt;
  dynamic prModifiedAt;

  PrResultData({
    this.prTestDataId,
    this.prUser,
    this.prTestPaper,
    this.prAttempted,
    this.prUnattempted,
    this.prTotalMarks,
    this.prTotalCurrect,
    this.prTotalIncurrect,
    this.prTimeLeft,
    this.prReview,
    this.prStatus,
    this.prCreatedAt,
    this.prModifiedAt,
  });

  factory PrResultData.fromJson(Map<String, dynamic> json) => PrResultData(
        prTestDataId: json["PR_TEST_DATA_ID"],
        prUser:
            json["PR_USER"] == null ? null : PrUser.fromJson(json["PR_USER"]),
        prTestPaper: json["PR_TEST_PAPER"] == null
            ? null
            : PrTestPaper.fromJson(json["PR_TEST_PAPER"]),
        prAttempted: json["PR_ATTEMPTED"],
        prUnattempted: json["PR_UNATTEMPTED"],
        prTotalMarks: json["PR_TOTAL_MARKS"],
        prTotalCurrect: json["PR_TOTAL_CURRECT"],
        prTotalIncurrect: json["PR_TOTAL_INCURRECT"],
        prTimeLeft: json["PR_TIME_LEFT"],
        prReview: json["PR_REVIEW"],
        prStatus: json["PR_STATUS"],
        prCreatedAt:json["PR_CREATED_AT"],
        prModifiedAt:json["PR_MODIFIED_AT"],
      );

  Map<String, dynamic> toJson() => {
        "PR_TEST_DATA_ID": prTestDataId,
        "PR_USER": prUser?.toJson(),
        "PR_TEST_PAPER": prTestPaper?.toJson(),
        "PR_ATTEMPTED": prAttempted,
        "PR_UNATTEMPTED": prUnattempted,
        "PR_TOTAL_MARKS": prTotalMarks,
        "PR_TOTAL_CURRECT": prTotalCurrect,
        "PR_TOTAL_INCURRECT": prTotalIncurrect,
        "PR_TIME_LEFT": prTimeLeft,
        "PR_REVIEW": prReview,
        "PR_STATUS": prStatus,
        "PR_CREATED_AT": prCreatedAt?.toIso8601String(),
        "PR_MODIFIED_AT": prModifiedAt?.toIso8601String(),
      };
}

class PrTestPaper {
  int? prTestPaperId;
  String? prName;
  String? prTimeDuration;
  String? prPaperType;
  String? prTotalQuestions;
  String? prTotalMarks;
  String? prDescription;
  String? prInstruction;
  int? prStatus;
  dynamic prCreatedAt;
  dynamic prModifiedAt;
  int? prBook;

  PrTestPaper({
    this.prTestPaperId,
    this.prName,
    this.prTimeDuration,
    this.prPaperType,
    this.prTotalQuestions,
    this.prTotalMarks,
    this.prDescription,
    this.prInstruction,
    this.prStatus,
    this.prCreatedAt,
    this.prModifiedAt,
    this.prBook,
  });

  factory PrTestPaper.fromJson(Map<String, dynamic> json) => PrTestPaper(
        prTestPaperId: json["PR_TEST_PAPER_ID"],
        prName: json["PR_NAME"],
        prTimeDuration: json["PR_TIME_DURATION"],
        prPaperType: json["PR_PAPER_TYPE"],
        prTotalQuestions: json["PR_TOTAL_QUESTIONS"],
        prTotalMarks: json["PR_TOTAL_MARKS"],
        prDescription: json["PR_DESCRIPTION"],
        prInstruction: json["PR_INSTRUCTION"],
        prStatus: json["PR_STATUS"],
        prCreatedAt: json["PR_CREATED_AT"],
        prModifiedAt: json["PR_MODIFIED_AT"],
        prBook: json["PR_BOOK"],
      );

  Map<String, dynamic> toJson() => {
        "PR_TEST_PAPER_ID": prTestPaperId,
        "PR_NAME": prName,
        "PR_TIME_DURATION": prTimeDuration,
        "PR_PAPER_TYPE": prPaperType,
        "PR_TOTAL_QUESTIONS": prTotalQuestions,
        "PR_TOTAL_MARKS": prTotalMarks,
        "PR_DESCRIPTION": prDescription,
        "PR_INSTRUCTION": prInstruction,
        "PR_STATUS": prStatus,
        "PR_CREATED_AT": prCreatedAt?.toIso8601String(),
        "PR_MODIFIED_AT": prModifiedAt?.toIso8601String(),
        "PR_BOOK": prBook,
      };
}

class PrUser {
  int? prUserId;
  PrSchool? prSchool;
  PrDepartment? prDepartment;
  PrDesignation? prDesignation;
  String? prName;
  String? prCode;
  String? prEmail;
  String? prPhone;
  String? prPassword;
  dynamic prDob;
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
  dynamic prCreatedAt;
  dynamic prModifiedAt;

  PrUser({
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

  factory PrUser.fromJson(Map<String, dynamic> json) => PrUser(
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
        prCreatedAt: json["PR_CREATED_AT"],
        prModifiedAt: json["PR_MODIFIED_AT"],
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
        "PR_DOB":
            "${prDob!.year.toString().padLeft(4, '0')}-${prDob!.month.toString().padLeft(2, '0')}-${prDob!.day.toString().padLeft(2, '0')}",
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
  dynamic prCreatedAt;
  dynamic prModifiedAt;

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
        prCreatedAt: json["PR_CREATED_AT"],
        prModifiedAt: json["PR_MODIFIED_AT"],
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
  dynamic prCreatedAt;
  dynamic prModifiedAt;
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
        prCreatedAt: json["PR_CREATED_AT"],
        prModifiedAt: json["PR_MODIFIED_AT"],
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
  dynamic prCreatedAt;
  dynamic prModifiedAt;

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
        prCreatedAt: json["PR_CREATED_AT"],
        prModifiedAt: json["PR_MODIFIED_AT"],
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
