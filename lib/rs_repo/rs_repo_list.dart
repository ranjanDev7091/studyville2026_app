
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../cbt_api/cbt_api.dart';
import '../constant/rs_m_c.dart';
import '../constant/rs_u.dart';
import '../db/cache/preference_handler.dart';
import '../model/application_tg_model.dart';
import '../model/book_content_data.dart';
import '../model/category_model.dart';
import '../model/response.dart';
import '../model/rs_books_model.dart';
import '../model/vcb_tech_model.dart';
import '../screens/classes/classes_model.dart';
import '../screens/flash_card_list/chapter_list_model.dart';
import '../screens/flash_card_list/comment_list_model.dart';
import '../screens/home/recent_model.dart';
import '../utils/rs_l_t_s_am.dart';
import '../widget/app_update.dart';

class RSRepo {
  StudyVilleRecentModel studyvilleData = StudyVilleRecentModel(
    prPdfData: [],
    prVodeoData: [],
  );

  Future<void> getPostsListByUrlRecent({
    required Map<String, dynamic> data,
    required String urlStr,
    String codeType = "",
    required Function() beforeSend,
    required Function(ApiResponse<StudyVilleRecentModel> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    var url = RSUrls.cbtBaseUrl(urlStr);

    CbtRequest(url: url, data: data).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        if (data["STATUS"] == "SUCCESS") {
          try {
            if (data['DATA'] != null) {
              studyvilleData = StudyVilleRecentModel.fromJson(data['DATA']);
            }
          } catch (e) {
            RSLTSAM.reosparkLog(e.toString());
            // cbtCommonList = [];
          }
        } else {
          RSLTSAM.reosparkLog(data['MESSAGE']);
        }
        onSuccess(
          ApiResponse(
            isSuccess: (data["DATA"] != null),
            errorCause: data["MESSAGE"] ?? "",
            resObject: studyvilleData,
          ),
        );
      },
      onError: (error) => {onError(error)},
    );
  }

  // Future<void> getPostQr({
  //   required Map<String, dynamic> data,
  //   required String urlStr,
  //   String codeType = "",
  //   required Function() beforeSend,
  //   required Function(ApiResponse<BooksData> posts) onSuccess,
  //   required Function(dynamic error) onError,
  // }) async {
  //   var url = RSUrls.cbtBaseUrl(urlStr);
  //
  //   CbtRequest(url: url, data: data, isStandredData: true).postRequest(
  //     beforeSend: () => {beforeSend()},
  //     onSuccess: (data) {
  //       try {
  //         onSuccess(
  //           ApiResponse(
  //             isSuccess: (data["STATUS"] == "SUCCESS"),
  //             errorCause: data["MESSAGE"] ?? "",
  //             resObject: BooksData.fromJson(data['DATA']),
  //           ),
  //         );
  //       } catch (e) {
  //         RSLTSAM.reosparkLog(e.toString());
  //         // cbtCommonList = [];
  //       }
  //     },
  //     onError: (error) => {onError(error)},
  //   );
  // }

  Future<void> getPostQr({
    required Map<String, dynamic> data,
    required String urlStr,
    String codeType = "",
    required Function() beforeSend,
    required Function(ApiResponse<BooksData> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {

    var url = RSUrls.cbtBaseUrl(urlStr);

    CbtRequest(
      url: url,
      data: data,
      isStandredData: true,
    ).postRequest(

      beforeSend: () => beforeSend(),

      onSuccess: (response) {

        try {

          debugPrint("QR RESPONSE => $response");

          BooksData? bookData;

          final dynamic responseData = response["DATA"];

          if (responseData is List && responseData.isNotEmpty) {

            bookData = BooksData.fromJson(
              Map<String, dynamic>.from(responseData.first),
            );
          }

          else if (responseData is Map<String, dynamic>) {

            bookData = BooksData.fromJson(responseData);
          }

          onSuccess(

            ApiResponse(

              isSuccess:
              response["STATUS"] == "SUCCESS",

              errorCause:
              response["MESSAGE"] ?? "",

              resObject: bookData,
            ),
          );

        } catch (e) {

          debugPrint("QR ERROR => $e");

          onError(e);
        }
      },

      onError: (error) {

        onError(error);
      },
    );
  }

  Future<void> addActivity({
    required String type,
    required String id,
    required Function() beforeSend,
    required Function(ApiResponse<bool> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    var token = await prefHandler.getUserToken();
    Map<String, dynamic> param = {
      "PR_TOKEN": token,
      "PR_CONTENT_TYPE": type,
      "PR_CONTENT_ID": int.parse(id),
    };

    CbtRequest(
      url: RSUrls.activityAdd,
      data: param,
      isStandredData: true,
    ).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        onSuccess(
          ApiResponse(
            isSuccess: (data["STATUS"] == "SUCCESS"),
            errorCause: data["MESSAGE"],
            resObject: data["STATUS"] == "SUCCESS",
          ),
        );
      },
      onError: (error) => {onError(error)},
    );
  }

  void getUserProfile({
    required Function() beforeSend,
    required Function(ApiResponse<UserProfileGet> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    var token = await prefHandler.getUserToken();
    Map<String, dynamic> param = {"PR_TOKEN": token};

    CbtRequest(
      url: RSUrls.userProfile,
      data: param,
      isStandredData: true,
    ).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        onSuccess(
          ApiResponse(
            isSuccess: (data["STATUS"] == "SUCCESS"),
            errorCause: data["MESSAGE"],
            resObject: UserProfileGet.fromJson(data['DATA']),
          ),
        );
      },
      onError: (error) => {onError(error)},
    );
  }

  void updateUserProfile({
    String name = "",
    String email = "",
    String dob = "",
    String address = "",
    String state = "",
    String pincode = "",
    String image = "",
    String classStr = "",
    String school = "",
    required Function() beforeSend,
    required Function(ApiResponse<bool> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    var token = await prefHandler.getUserToken();
    Map<String, dynamic> param = {
      "PR_TOKEN": token,
      "PR_NAME": name,
      "PR_EMAIL": email,
      "PR_DOB": dob,
      "PR_GENDER": "",
      "PR_ADDRESS": address,
      "PR_STATE": state,
      "PR_PINCODE": pincode,
      "PR_PROFILE_PIC": image,
      "PR_ABOUT_ME": /*school + "^" +*/ classStr,
    };

    CbtRequest(
      url: RSUrls.updateProfile,
      data: param,
      isStandredData: true,
    ).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        onSuccess(
          ApiResponse(
            isSuccess: (data["STATUS"] == "SUCCESS"),
            errorCause: data["MESSAGE"],
            resObject: data["STATUS"] == "SUCCESS",
          ),
        );
      },
      onError: (error) => {onError(error)},
    );
  }

  void addWatchActivity({
    required String id,
    required Function() beforeSend,
    required Function(ApiResponse<bool> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    var token = await prefHandler.getUserToken();
    Map<String, dynamic> param = {"PR_TOKEN": token, "PR_VIDEO": int.parse(id)};

    CbtRequest(
      url: RSUrls.viewData,
      data: param,
      isStandredData: false,
    ).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        onSuccess(
          ApiResponse(
            isSuccess: (data["STATUS"] == "SUCCESS"),
            errorCause: data["MESSAGE"],
            resObject: data["STATUS"] == "SUCCESS",
          ),
        );
      },
      onError: (error) => {onError(error)},
    );
  }

  Future<void> callApi({
    required Map<String, dynamic> reqData,
    required Function() beforeSend,
    required Function(ApiResponse posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    CbtRequest(
      url: RSUrls.addFavourite,
      data: reqData,
      isStandredData: true,
    ).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        onSuccess(
          ApiResponse(
            isSuccess: (data["STATUS"] == "SUCCESS"),
            errorCause: data['MESSAGE'] ?? "",
          ),
        );
      },
      onError: onError,
    );
  }

  List<PrVodeoDatum> favVideoList = List.empty(growable: true);
  List<BooksData> favRecentBooks = List.empty(growable: true);
  List<BooksData> booksList = List.empty(growable: true);
  List<CategoryModel> categoryList = List.empty(growable: true);
  List<ClassDataModel> classesList = List.empty(growable: true);
  List<ApplicationTg> applicationTG = List.empty(growable: true);

  Future<void> callBookApi({
    required Map<String, dynamic> reqData,
    required Function() beforeSend,
    required bool isFavBook,
    required Function(ApiResponse posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    CbtRequest(
      url: RSUrls.getFavouriteList,
      data: reqData,
      isStandredData: true,
    ).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        if (data["STATUS"] == "SUCCESS") {
          if (data['DATA'].length > 0) {
            for (var bookData in data['DATA']) {
              favRecentBooks.add(BooksData.fromJson(bookData));
            }
          }
        }
        onSuccess(
          ApiResponse(
            isSuccess: (data["STATUS"] == "SUCCESS"),
            errorCause: data['MESSAGE'] ?? "",
            resObject:  favRecentBooks,
          ),
        );
      },
      onError: onError,
    );
  }

  Future<void> callBookApiRecent({
    required Map<String, dynamic> reqData,
    required Function() beforeSend,
    required bool isFavBook,
    required Function(ApiResponse posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    CbtRequest(
      url: RSUrls.getRecentDataList,
      data: reqData,
      isStandredData: true,
    ).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        if (data["STATUS"] == "SUCCESS") {
          if (data['DATA'].length > 0) {
            for (var bookData in data['DATA']) {
              favRecentBooks.add(BooksData.fromJson(bookData));
            }
          }
        }
        onSuccess(
          ApiResponse(
            isSuccess: (data["STATUS"] == "SUCCESS"),
            errorCause: data['MESSAGE'] ?? "",
            resObject: favRecentBooks,
          ),
        );
      },
      onError: onError,
    );
  }

  void getBooksData({
    required Map<String, String?> reqData,
    required Function(ApiResponse<List<BooksData>> booksData) onSuccess,
    required Function(dynamic error) onError,
    required Function() beforeSend,
  }) {
    booksList.clear();
    CbtRequest(
      url: RSUrls.book_list,
      data: reqData,
      isStandredData: true,
    ).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        if (data["STATUS"] == "SUCCESS") {
          if (data['DATA'].length > 0) {
            for (var bookData in data['DATA']) {
              booksList.add(BooksData.fromJson(bookData));
            }
          }
        }
        onSuccess(
          ApiResponse(
            isSuccess: (data["STATUS"] == "SUCCESS"),
            errorCause: data['MESSAGE'] ?? "",
            resObject: booksList,
          ),
        );
      },
      onError: onError,
    );
  }

  void getCategoryList({
    required Map<String, String?> reqData,
    required Function(ApiResponse<List<CategoryModel>> booksData) onSuccess,
    required Function(dynamic error) onError,
    required Function() beforeSend,
  })
  {
    categoryList.clear();
    CbtRequest(
      url: RSUrls.categoryList,
      data: reqData,
      isStandredData: true,
    ).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        if (data["STATUS"] == "SUCCESS") {
          if (data['DATA'].length > 0) {
            for (var bookData in data['DATA']) {
              categoryList.add(CategoryModel.fromJson(bookData));
            }
          }
        }
        onSuccess(
          ApiResponse(
            isSuccess: (data["STATUS"] == "SUCCESS"),
            errorCause: data['MESSAGE'] ?? "",
            resObject: categoryList,
          ),
        );
      },
      onError: (error) {},
    );
  }

  void getClassList({
    required Map<String, String?> reqData,
    required Function(ApiResponse<List<ClassDataModel>> booksData) onSuccess,
    required Function(dynamic error) onError,
    required Function() beforeSend,
  })
  {
    classesList.clear();
    CbtRequest(
      url: RSUrls.classList,
      data: reqData,
      isStandredData: true,
    ).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        if (data["STATUS"] == "SUCCESS") {
          if (data['DATA'].length > 0) {
            for (var bookData in data['DATA']) {
              classesList.add(ClassDataModel.fromJson(bookData));
            }
          }
        }
        onSuccess(
          ApiResponse(
            isSuccess: (data["STATUS"] == "SUCCESS"),
            errorCause: data['MESSAGE'] ?? "",
            resObject: classesList,
          ),
        );
      },
      onError: onError,
    );
  }

  // void getApplicationTG({
  //   required Map<String, String?> reqData,
  //   required Function(ApiResponse<List<ApplicationTg>> booksData) onSuccess,
  //   required Function(dynamic error) onError,
  //   required Function() beforeSend,
  // }) {
  //   applicationTG.clear();
  //   CbtRequest(
  //     url: RSUrls.tg_list,
  //     data: reqData,
  //     isStandredData: true,
  //   ).postRequest(
  //     beforeSend: () => {beforeSend()},
  //     onSuccess: (data) {
  //       if (data["STATUS"] == "SUCCESS") {
  //         if (data['DATA'].length > 0) {
  //           for (var bookData in data['DATA']) {
  //             applicationTG.add(ApplicationTg.fromJson(bookData));
  //           }
  //         }
  //       }
  //       onSuccess(
  //         ApiResponse(
  //           isSuccess: (data["STATUS"] == "SUCCESS"),
  //           errorCause: data['MESSAGE'] ?? "",
  //           resObject: applicationTG,
  //         ),
  //       );
  //     },
  //     onError: onError,
  //   );
  // }

  void getApplicationTG({
    required Map<String, String?> reqData,
    required Function(ApiResponse<List<ApplicationTg>> booksData) onSuccess,
    required Function(dynamic error) onError,
    required Function() beforeSend,
  }) {
    applicationTG.clear();

    CbtRequest(
      url: RSUrls.tg_list,
      data: reqData,
      isStandredData: true,
    ).postRequest(
      beforeSend: () => beforeSend(),

      onSuccess: (data) {
        try {
          print("TG RESPONSE => $data");

          if (data["STATUS"] == "SUCCESS") {

            final dynamic responseData = data["DATA"];

            // DATA null
            if (responseData == null) {
              applicationTG.clear();
            }

            // DATA list
            else if (responseData is List) {
              for (var item in responseData) {
                applicationTG.add(
                  ApplicationTg.fromJson(
                    Map<String, dynamic>.from(item),
                  ),
                );
              }
            }

            // DATA single object
            else if (responseData is Map) {
              applicationTG.add(
                ApplicationTg.fromJson(
                  Map<String, dynamic>.from(responseData),
                ),
              );
            }
          }

          print("Application Length => ${applicationTG.length}");

          onSuccess(
            ApiResponse(
              isSuccess: true,
              errorCause: data["MESSAGE"] ?? "",
              resObject: applicationTG,
            ),
          );

        } catch (e) {
          print("TG PARSE ERROR => $e");

          onError(e);
        }
      },

      onError: (error) {
        print("TG API ERROR => $error");
        onError(error);
      },
    );
  }

  void getBookContentData({

    required Map<String, dynamic> reqData,

    required Function beforeSend,

    required Function(BookContentData data)
    onSuccess,

    required Function(dynamic error)
    onError,
  }) {

    CbtRequest(

      url: RSUrls.book_content_data,

      data: reqData,

      isStandredData: true,

    ).postRequest(

      beforeSend: () {

        beforeSend();
      },

      onSuccess: (data) {

        try {

          print(
              "BOOK CONTENT API => $data");

          final model =
          BookContentData.fromJson(

            data["DATA"],
          );

          onSuccess(model);

        } catch (e) {

          print(e);

          onError(e);
        }
      },

      onError: (e) {

        print(e);

        onError(e);
      },
    );
  }


  void checkTGCode({
    required Map<String, String?> reqData,
    required Function(ApiResponse<bool> booksData) onSuccess,
    required Function(dynamic error) onError,
    required Function() beforeSend,
  }) {
    CbtRequest(
      url: RSUrls.tg_validate,
      data: reqData,
      isStandredData: true,
    ).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        onSuccess(
          ApiResponse(
            isSuccess: (data["STATUS"] == "SUCCESS"),
            errorCause: data['MESSAGE'] ?? "",
            resObject: (data["STATUS"] == "SUCCESS"),
          ),
        );
      },
      onError: onError,
    );
  }


  Future<void> addComment({
    required Map<String, dynamic> data,
    required String urlStr,
    String codeType = "",
    required Function() beforeSend,
    required Function(ApiResponse<String> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    var url = RSUrls.cbtBaseUrl(urlStr);

    CbtRequest(url: url, data: data).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        try {
          onSuccess(
            ApiResponse(
              isSuccess: (data["STATUS"] == "SUCCESS"),
              errorCause: data["MESSAGE"] ?? "",
              resObject: data["MESSAGE"] ?? "",
            ),
          );
        } catch (e) {
          print(e.toString());
        }
      },
      onError: (error) => {onError(error)},
    );
  }

  Future<void> getChapterVideo({
    required Map<String, dynamic> data,
    required String urlStr,
    String codeType = "",
    required Function() beforeSend,
    required Function(ApiResponse<ChapterListModel> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    var url = RSUrls.cbtBaseUrl(urlStr);

    CbtRequest(url: url, data: data).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        try {
          onSuccess(
            ApiResponse(
              isSuccess: (data["DATA"].length > 0),
              errorCause: data["MESSAGE"] ?? "",
              resObject: ChapterListModel.fromJson(data),
            ),
          );
        } catch (e) {
          print(e.toString());
        }
      },
      onError: (error) => {onError(error)},
    );
  }

  Future<void> getCommentList({
    required Map<String, dynamic> data,
    required String urlStr,
    String codeType = "",
    required Function() beforeSend,
    required Function(ApiResponse<CommentListModel> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    var url = RSUrls.cbtBaseUrl(urlStr);

    CbtRequest(url: url, data: data).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        try {
          onSuccess(
            ApiResponse(
              isSuccess: (data["DATA"].length > 0),
              errorCause: data["MESSAGE"] ?? "",
              resObject: CommentListModel.fromJson(data),
            ),
          );
        } catch (e) {
          print(e.toString());
        }
      },
      onError: (error) => {onError(error)},
    );
  }

  Future<void> checkAppUpdate() async {
    var token = await prefHandler.getUserToken();
    CbtRequest(
      url: RSUrls.check_app_update,
      data: {
        "PR_TOKEN": token,
        "PR_APP_KEY": RSConfig.application,
        "PR_VERSION": RSConfig.app_version,
      },
      isStandredData: true,
    ).postRequest(
      beforeSend: () => {},
      onSuccess: (data) {
        try {
          if (data["STATUS"] == "SUCCESS") {
            try {
              if (data["DATA"]["PR_IS_NEED_UPDATE"] == true) {
                showDialog<String>(
                  context: Get.context!,
                  builder: (BuildContext context) =>
                      Dialog.fullscreen(
                        child: AppUpdateScreen(
                          title: "Update!!",
                          message: data["MESSAGE"],
                          image: data["DATA"]["PR_URL"],
                        ),
                      ),
                ).then((v) {
                  Get.back();
                });
              }
              return false;
            } catch (e) {
              print(e);
              return true;
            }
          } else {
            return true;
          }
        } catch (e) {
          print(e.toString());
        }
      },
      onError: (error) => {},
    );
  }
}

class AddFavRepo {
  Future<void> callApi({
    required Map<String, dynamic> reqData,
    required Function() beforeSend,
    required Function(ApiResponse posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    CbtRequest(
      url: RSUrls.addFavourite,
      data: reqData,
      isStandredData: true,
    ).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        onSuccess(
          ApiResponse(
            isSuccess: (data["STATUS"] == "SUCCESS"),
            errorCause: data['MESSAGE'] ?? "",
          ),
        );
      },
      onError: onError,
    );
  }
}

class OnLineLearnRepo {
  Future<void> getCBData({
    required Map<String, dynamic> data,
    required String urlStr,
    String codeType = "",
    required Function() beforeSend,
    required Function(ApiResponse<BookContentData> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    CbtRequest(url: urlStr, data: data, isStandredData: true).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        try {
          onSuccess(
            ApiResponse(
              isSuccess: true,
              errorCause: data["MESSAGE"] ?? "",
              resObject: BookContentData.fromJson(data["DATA"]),
            ),
          );
        } catch (e) {
          print(e.toString());
        }
      },
      onError: (error) => {onError(error)},
    );
  }
}

