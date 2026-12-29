import 'package:get/get.dart';

class PrVideo {
  int? prVideoId;
  String? prName;
  String? prVideoUrl;
  String? prDescription;
  String? prType;
  RxBool prIsFav;
  String? prIcon;

  PrVideo({
    this.prVideoId,
    this.prName,
    this.prVideoUrl,
    this.prDescription,
    this.prType,
    this.prIcon,
    bool? prIsFav,
  }) : prIsFav = (prIsFav ?? false).obs;

  factory PrVideo.fromJson(Map<String, dynamic> json) => PrVideo(
    prVideoId: json["PR_VIDEO_ID"],
    prName: json["PR_NAME"],
    prVideoUrl: json["PR_VIDEO_URL"],
    prDescription: json["PR_DESCRIPTION"],
    prType: json["PR_TYPE"],
    prIcon: json["PR_ICON"],
    prIsFav: json["PR_IS_FAVORITE"] ?? false,
  );

  Map<String, dynamic> toJson() => {
    "PR_VIDEO_ID": prVideoId,
    "PR_NAME": prName,
    "PR_VIDEO_URL": prVideoUrl,
    "PR_DESCRIPTION": prDescription,
    "PR_TYPE": prType,
    "PR_ICON": prIcon,
  };
}

class VcbTechModel {
  String? status;
  String? message;
  Data? data;

  VcbTechModel({
    this.status,
    this.message,
    this.data,
  });

  factory VcbTechModel.fromJson(Map<String, dynamic> json) => VcbTechModel(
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
  int? prBookId;
  Pr? prCategory;
  Pr? prClass;
  Pr? prSubject;
  String? prName;
  String? prIcon;
  RxBool prIsFav;
  String? prDescription;
  List<dynamic>? prFlashCard;
  List<dynamic>? prPdfData;
  List<PrVideoDatum>? prVideoData;
  List<PrDatum>? prActivityData;
  List<PrChapter>? prTestGeneratorData;

  Data({
    this.prBookId,
    this.prCategory,
    this.prClass,
    this.prSubject,
    this.prName,
    this.prIcon,
    bool? prIsFav,
    this.prDescription,
    this.prFlashCard,
    this.prPdfData,
    this.prVideoData,
    this.prActivityData,
    this.prTestGeneratorData,
  }) : prIsFav = (prIsFav ?? false).obs;

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    prBookId: json["PR_BOOK_ID"],
    prCategory: json["PR_CATEGORY"] == null
        ? null
        : Pr.fromJson(json["PR_CATEGORY"]),
    prClass:
    json["PR_CLASS"] == null ? null : Pr.fromJson(json["PR_CLASS"]),
    prSubject:
    json["PR_SUBJECT"] == null ? null : Pr.fromJson(json["PR_SUBJECT"]),
    prName: json["PR_NAME"],
    prIcon: json["PR_ICON"],
    prIsFav: json["PR_IS_FAVORITE"] ?? false,
    prDescription: json["PR_DESCRIPTION"],
    prFlashCard: json["PR_FLASH_CARD"] == null
        ? []
        : List<dynamic>.from(json["PR_FLASH_CARD"]!.map((x) => x)),
    prPdfData: json["PR_PDF_DATA"] == null
        ? []
        : List<dynamic>.from(json["PR_PDF_DATA"]!.map((x) => x)),
    prVideoData: json["PR_VIDEO_DATA"] == null
        ? []
        : List<PrVideoDatum>.from(
        json["PR_VIDEO_DATA"]!.map((x) => PrVideoDatum.fromJson(x))),
    prActivityData: json["PR_ACTIVITY_DATA"] == null
        ? []
        : List<PrDatum>.from(
        json["PR_ACTIVITY_DATA"]!.map((x) => PrDatum.fromJson(x))),
    prTestGeneratorData: json["PR_TEST_GENERATOR_DATA"] == null
        ? []
        : List<PrChapter>.from(json["PR_TEST_GENERATOR_DATA"]!
        .map((x) => PrChapter.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "PR_BOOK_ID": prBookId,
    "PR_CATEGORY": prCategory?.toJson(),
    "PR_CLASS": prClass?.toJson(),
    "PR_SUBJECT": prSubject?.toJson(),
    "PR_NAME": prName,
    "PR_ICON": prIcon,
    "PR_DESCRIPTION": prDescription,
    "PR_FLASH_CARD": prFlashCard == null
        ? []
        : List<dynamic>.from(prFlashCard!.map((x) => x)),
    "PR_PDF_DATA": prPdfData == null
        ? []
        : List<dynamic>.from(prPdfData!.map((x) => x)),
    "PR_VIDEO_DATA": prVideoData == null
        ? []
        : List<dynamic>.from(prVideoData!.map((x) => x.toJson())),
    "PR_ACTIVITY_DATA": prActivityData == null
        ? []
        : List<dynamic>.from(prActivityData!.map((x) => x.toJson())),
    "PR_TEST_GENERATOR_DATA": prTestGeneratorData == null
        ? []
        : List<dynamic>.from(prTestGeneratorData!.map((x) => x.toJson())),
  };
}

class PrDatum {
  int? prChapterId;
  String? prName;
  PrIcon? prIcon;
  String? prDescription;
  List<PrActivityType>? prActivityType;
  List<PrQuestionType>? prQuestionType;

  PrDatum({
    this.prChapterId,
    this.prName,
    this.prIcon,
    this.prDescription,
    this.prActivityType,
    this.prQuestionType,
  });

  factory PrDatum.fromJson(Map<String, dynamic> json) => PrDatum(
    prChapterId: json["PR_CHAPTER_ID"],
    prName: json["PR_NAME"],
    prIcon: prIconValues.map[json["PR_ICON"]]!,
    prDescription: json["PR_DESCRIPTION"],
    prActivityType: json["PR_ACTIVITY_TYPE"] == null
        ? []
        : List<PrActivityType>.from(json["PR_ACTIVITY_TYPE"]!
        .map((x) => PrActivityType.fromJson(x))),
    prQuestionType: json["PR_QUESTION_TYPE"] == null
        ? []
        : List<PrQuestionType>.from(json["PR_QUESTION_TYPE"]!
        .map((x) => PrQuestionType.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "PR_CHAPTER_ID": prChapterId,
    "PR_NAME": prName,
    "PR_ICON": prIconValues.reverse[prIcon],
    "PR_DESCRIPTION": prDescription,
    "PR_ACTIVITY_TYPE": prActivityType == null
        ? []
        : List<dynamic>.from(prActivityType!.map((x) => x.toJson())),
    "PR_QUESTION_TYPE": prQuestionType == null
        ? []
        : List<dynamic>.from(prQuestionType!.map((x) => x.toJson())),
  };
}

class PrActivityType {
  int? prTypeId;
  String? prName;
  String? prCode;
  List<dynamic>? prActivity;

  PrActivityType({
    this.prTypeId,
    this.prName,
    this.prCode,
    this.prActivity,
  });

  factory PrActivityType.fromJson(Map<String, dynamic> json) => PrActivityType(
    prTypeId: json["PR_TYPE_ID"] ?? 0,
    prName: json["PR_NAME"] ?? "",
    prCode: json["PR_CODE"],
    prActivity: json["PR_ACTIVITY"] == null
        ? []
        : List<dynamic>.from(json["PR_ACTIVITY"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "PR_TYPE_ID": prTypeId,
    "PR_NAME": prName,
    "PR_CODE": prCode,
    "PR_ACTIVITY": prActivity == null
        ? []
        : List<dynamic>.from(prActivity!.map((x) => x)),
  };
}

enum PrIcon { MEDIA_DEFAULT_IMG_PNG }

final prIconValues =
EnumValues({"/media/default-img.png": PrIcon.MEDIA_DEFAULT_IMG_PNG});

class PrQuestionType {
  int? prQuestionTypeId;
  PrQuestionTypePrName? prName;
  String? prCode;
  PrIcon? prIcon;
  String? prDescription;
  List<dynamic>? prQuestions;

  PrQuestionType({
    this.prQuestionTypeId,
    this.prName,
    this.prCode,
    this.prIcon,
    this.prDescription,
    this.prQuestions,
  });

  factory PrQuestionType.fromJson(Map<String, dynamic> json) => PrQuestionType(
    prQuestionTypeId: json["PR_QUESTION_TYPE_ID"],
    prName: prQuestionTypePrNameValues.map[json["PR_NAME"]]!,
    prCode: json["PR_CODE"],
    prIcon: prIconValues.map[json["PR_ICON"]]!,
    prDescription: json["PR_DESCRIPTION"],
    prQuestions: json["PR_QUESTIONS"] == null
        ? []
        : List<dynamic>.from(json["PR_QUESTIONS"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "PR_QUESTION_TYPE_ID": prQuestionTypeId,
    "PR_NAME": prQuestionTypePrNameValues.reverse[prName],
    "PR_CODE": prCode,
    "PR_ICON": prIconValues.reverse[prIcon],
    "PR_DESCRIPTION": prDescription,
    "PR_QUESTIONS": prQuestions == null
        ? []
        : List<dynamic>.from(prQuestions!.map((x) => x)),
  };
}

enum PrQuestionTypePrName {
  CIRCLE_THE_FOLLOWING,
  FILL_IN_THE_BLANK,
  LONG_ANSWER_TYPE_QUESTIONS,
  MATCH_THE_FOLLOWING,
  MISCELLANEOUS,
  MULTIPLE_CHOICE_QUESTIONS,
  SHORT_ANSWER_TYPE_QUESTIONS,
  TRUE_AND_FALSE,
  UNDERLINE_THE_FOLLOWING
}

final prQuestionTypePrNameValues = EnumValues({
  "CIRCLE THE FOLLOWING": PrQuestionTypePrName.CIRCLE_THE_FOLLOWING,
  "FILL IN THE BLANK": PrQuestionTypePrName.FILL_IN_THE_BLANK,
  "LONG ANSWER TYPE QUESTIONS": PrQuestionTypePrName.LONG_ANSWER_TYPE_QUESTIONS,
  "MATCH THE FOLLOWING": PrQuestionTypePrName.MATCH_THE_FOLLOWING,
  "MISCELLANEOUS": PrQuestionTypePrName.MISCELLANEOUS,
  "MULTIPLE CHOICE QUESTIONS": PrQuestionTypePrName.MULTIPLE_CHOICE_QUESTIONS,
  "SHORT ANSWER TYPE QUESTIONS":
  PrQuestionTypePrName.SHORT_ANSWER_TYPE_QUESTIONS,
  "TRUE AND FALSE": PrQuestionTypePrName.TRUE_AND_FALSE,
  "UNDERLINE THE FOLLOWING": PrQuestionTypePrName.UNDERLINE_THE_FOLLOWING
});

class Pr {
  int? prCategoryId;
  String? prName;
  String? prIcon;
  String? prDescription;
  int? prStatus;
  DateTime? prCreatedAt;
  DateTime? prModifiedAt;
  int? prClassId;
  int? prSubjectId;

  Pr({
    this.prCategoryId,
    this.prName,
    this.prIcon,
    this.prDescription,
    this.prStatus,
    this.prCreatedAt,
    this.prModifiedAt,
    this.prClassId,
    this.prSubjectId,
  });

  factory Pr.fromJson(Map<String, dynamic> json) => Pr(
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
    "PR_SUBJECT_ID": prSubjectId,
  };
}

class PrVideoDatum {
  int? prChapterId;
  String? prName;
  PrIcon? prIcon;
  String? prDescription;
  PrVideo? prVideo;
  RxBool prIsFav;
  List<dynamic>? prTopic;

  PrVideoDatum({
    this.prChapterId,
    this.prName,
    this.prIcon,
    this.prDescription,
    this.prVideo,
    bool? prIsFav,
    this.prTopic,
  })  : prIsFav = (prIsFav ?? false).obs;

  factory PrVideoDatum.fromJson(Map<String, dynamic> json) => PrVideoDatum(
    prChapterId: json["PR_CHAPTER_ID"],
    prName: json["PR_NAME"],
    prIcon: prIconValues.map[json["PR_ICON"]]!,
    prDescription: json["PR_DESCRIPTION"],
    prIsFav: json["PR_IS_FAVORITE"] ?? false,
    prVideo: json["PR_VIDEO"] == null
        ? null
        : PrVideo.fromJson(json["PR_VIDEO"]),
    prTopic: json["PR_TOPIC"] == null
        ? []
        : List<dynamic>.from(json["PR_TOPIC"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "PR_CHAPTER_ID": prChapterId,
    "PR_NAME": prName,
    "PR_ICON": prIconValues.reverse[prIcon],
    "PR_DESCRIPTION": prDescription,
    "PR_VIDEO": prVideo?.toJson(),
    "PR_TOPIC":
    prTopic == null ? [] : List<dynamic>.from(prTopic!.map((x) => x)),
  };
}

// class PrVideo {
//   PrVideo();
//
//   factory PrVideo.fromJson(Map<String, dynamic> json) => PrVideo(
//   );
//
//   Map<String, dynamic> toJson() => {
//   };
// }

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}



class TestGeneratorMainModel {
  int? prBookId;
  String? prCategory;
  String? prClass;
  String? prSubject;
  String? prName;
  String? prCode;
  String? prIcon;
  dynamic prDescription;
  List<PrChapter>? prChapters;
  TestGeneratorMainModel({
    this.prBookId,
    this.prCategory,
    this.prClass,
    this.prSubject,
    this.prName,
    this.prCode,
    this.prIcon,
    this.prDescription,
    this.prChapters,
  });

  factory TestGeneratorMainModel.fromJson(Map<String, dynamic> json) =>
      TestGeneratorMainModel(
        prBookId: json["PR_BOOK_ID"],
        prCategory: json["PR_CATEGORY"],
        prClass: json["PR_CLASS"],
        prSubject: json["PR_SUBJECT"],
        prName: json["PR_NAME"],
        prCode: json["PR_CODE"],
        prIcon: json["PR_ICON"]!,
        prDescription: json["PR_DESCRIPTION"],
        prChapters: json["PR_CHAPTERS"] == null
            ? []
            : List<PrChapter>.from(
            json["PR_CHAPTERS"]!.map((x) => PrChapter.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "PR_BOOK_ID": prBookId,
    "PR_CATEGORY": prCategory,
    "PR_CLASS": prClass,
    "PR_SUBJECT": prSubject,
    "PR_NAME": prName,
    "PR_CODE": prCode,
    "PR_ICON": prIcon,
    "PR_DESCRIPTION": prDescription,
    "PR_CHAPTERS": prChapters == null
        ? []
        : List<PrChapter>.from(prChapters!.map((x) => x.toJson())),
  };
}

class PrChapter {
  int? prChapterId;
  String? prName;
  String? prCode;
  String? prIcon;
  String? prDescription;
  bool isSelected;
  List<PrQuestionType>? prQuestionType;

  PrChapter({
    this.prChapterId,
    this.prName,
    this.prCode,
    this.prIcon,
    this.prDescription,
    this.prQuestionType,
    this.isSelected = false,
  });

  factory PrChapter.fromJson(Map<String, dynamic> json) => PrChapter(
    prChapterId: json["PR_CHAPTER_ID"],
    prName: json["PR_NAME"],
    prCode: json["PR_CODE"],
    prIcon: json["PR_ICON"]!,
    prDescription: json["PR_DESCRIPTION"],
    prQuestionType: json["PR_QUESTION_TYPE"] == null
        ? []
        : List<PrQuestionType>.from(json["PR_QUESTION_TYPE"]!
        .map((x) => PrQuestionType.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "PR_CHAPTER_ID": prChapterId,
    "PR_NAME": prName,
    "PR_CODE": prCode,
    "PR_ICON": prIcon,
    "PR_DESCRIPTION": prDescription,
    "PR_QUESTION_TYPE": prQuestionType == null
        ? []
        : List<dynamic>.from(prQuestionType!.map((x) => x.toJson())),
  };
}

class MainQuestion {
  String? prQuestion;
  String? prDescription;
  String? prFirstOption;
  String? prSecondOption;
  String? prThirdOption;
  String? prFourthOption;
  String? prFifthOption;
  String? prAnswer;
  bool isSelected;

  MainQuestion({
    this.prQuestion,
    this.prDescription,
    this.prFirstOption,
    this.prSecondOption,
    this.prThirdOption,
    this.prFourthOption,
    this.prFifthOption,
    this.prAnswer,
    this.isSelected = false,
  });

  factory MainQuestion.fromJson(Map<String, dynamic> json) => MainQuestion(
    prQuestion: json["PR_QUESTION"] ?? "",
    prDescription: json["PR_DESCRIPTION"] ?? "",
    prFirstOption: json["PR_FIRST_OPTION"] ?? "",
    prSecondOption: json["PR_SECOND_OPTION"] ?? "",
    prThirdOption: json["PR_THIRD_OPTION"] ?? "",
    prFourthOption: json["PR_FOURTH_OPTION"] ?? "",
    prFifthOption: json["PR_FIFTH_OPTION"] ?? "",
    prAnswer: json["PR_ANSWER"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "PR_QUESTION": prQuestion,
    "PR_DESCRIPTION": prDescription,
    "PR_FIRST_OPTION": prFirstOption,
    "PR_SECOND_OPTION": prSecondOption,
    "PR_THIRD_OPTION": prThirdOption,
    "PR_FOURTH_OPTION": prFourthOption,
    "PR_FIFTH_OPTION": prFifthOption,
    "PR_ANSWER": prAnswer,
  };
}

class PaperQuestion {
  List<MainQuestion> mainQuestion;
  PrQuestionType type;

  PaperQuestion(this.mainQuestion, this.type);
}







// class PrQuestionType {
//   int? prQuestionTypeId;
//   String? prName;
//   String? prCode;
//   String? prIcon;
//   String? prDescription;
//   bool isSelected;
//   int? noOFQuestion;
//   int? marksPerQuestion;
//   List<MainQuestion>? mainQuestion;
//
//   PrQuestionType({
//     this.prQuestionTypeId,
//     this.prName,
//     this.prCode,
//     this.prIcon,
//     this.prDescription,
//     this.mainQuestion,
//     this.isSelected = false,
//     this.noOFQuestion = 0,
//     this.marksPerQuestion = 0,
//   });
//
//   factory PrQuestionType.fromJson(Map<String, dynamic> json) => PrQuestionType(
//     prQuestionTypeId: json["PR_QUESTION_TYPE_ID"],
//     prName: json["PR_NAME"]!,
//     prCode: json["PR_CODE"],
//     prIcon: json["PR_ICON"]!,
//     prDescription: json["PR_DESCRIPTION"],
//     mainQuestion: json["PR_QUESTIONS"] == null
//         ? []
//         : List<MainQuestion>.from(
//         json["PR_QUESTIONS"]!.map((x) => MainQuestion.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "PR_QUESTION_TYPE_ID": prQuestionTypeId,
//     "PR_NAME": prName,
//     "PR_CODE": prCode,
//     "PR_ICON": prIcon,
//     "PR_DESCRIPTION": prDescription,
//     "PR_QUESTIONS": mainQuestion == null
//         ? []
//         : List<dynamic>.from(mainQuestion!.map((x) => x.toJson())),
//   };
// }