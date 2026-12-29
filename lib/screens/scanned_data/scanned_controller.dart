import 'dart:async';

import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:studyville/screens/scanned_data/scanned_repo.dart';

import '../../db/cache/preference_handler.dart';
import '../../model/rs_books_model.dart';
import '../my_watch_list/watch_list_model.dart';

class ScannedController extends GetxController {
  final RxInt isSelectedPosition = (-1).obs;
  final RxList<BooksData> watchList = <BooksData>[].obs;
  final RxList<BooksData> watchListCopy = <BooksData>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isBookSelected = true.obs;
  RxBool? isTg = false.obs;
  String get contentType => isBookSelected.value ? "book" : "video";
  @override
  void onReady() async {
    watchList.clear();

    watchListCopy.clear();

    isSelectedPosition.value = 0;

    isTg!.value = (await prefHandler.getTGShow())!;

    await loadFavouriteBooks();

    super.onReady();
  }

  void openMenu(WatchListModel phMenu) async {
    // Get.to(() => DesignationLFView(phMenu), binding: DesignationLFBinding());
  }

  Future<void> loadRecentBooks() async {
    final completer = Completer<void>();

    isLoading.value = true;

    String? userId = await prefHandler.getLoginToken();

    if (userId == null || userId.trim().isEmpty) {
      userId = await prefHandler.getUserToken();
    }

    watchList.clear();
    watchListCopy.clear();

    ScannedRepo().getWatchList(
      data: {
        "PR_TOKEN": userId ?? "",
        "PR_CONTENT_TYPE": contentType,
        "PR_APP_KEY": "studyville",
      },
      urlStr: "content-api/recent-track-data",
      codeType: "",
      onSuccess: (posts) {
        if (posts.isSuccess && posts.resObject != null) {
          watchList.assignAll(posts.resObject!);
          watchListCopy.assignAll(posts.resObject!);
        } else {
          watchList.clear();
          watchListCopy.clear();
        }

        print("RECENT BOOKS LENGTH => ${watchList.length}");

        isLoading.value = false;
        update();

        if (!completer.isCompleted) {
          completer.complete();
        }
      },
      onError: (error) {
        watchList.clear();
        watchListCopy.clear();

        isLoading.value = false;
        update();

        if (!completer.isCompleted) {
          completer.complete();
        }
      },
      beforeSend: () {},
    );

    return completer.future;
  }

  Future<void> loadFavouriteBooks() async {
    final completer = Completer<void>();

    isLoading.value = true;

    String? userId = await prefHandler.getLoginToken();

    if (userId == null || userId.trim().isEmpty) {
      userId = await prefHandler.getUserToken();
    }

    watchList.clear();
    watchListCopy.clear();

    ScannedRepo().getWatchList(
      data: {
        "PR_TOKEN": userId ?? "",
        "PR_CONTENT_TYPE": contentType,
        "PR_APP_KEY": "studyville",
      },
      urlStr: "content-api/favorite-data",
      codeType: "",
      onSuccess: (posts) {
        if (posts.isSuccess && posts.resObject != null) {
          watchList.assignAll(posts.resObject!);
          watchListCopy.assignAll(posts.resObject!);
        } else {
          watchList.clear();
          watchListCopy.clear();
        }

        print("FAV BOOKS LENGTH => ${watchList.length}");

        isLoading.value = false;
        update();

        if (!completer.isCompleted) {
          completer.complete();
        }
      },
      onError: (error) {
        watchList.clear();
        watchListCopy.clear();

        isLoading.value = false;
        update();

        if (!completer.isCompleted) {
          completer.complete();
        }
      },
      beforeSend: () {},
    );

    return completer.future;
  }

  bool getShowTG() {
    return isTg!.value;
  }

  Future<void> loadSubject({bool isGoBack = false}) async {
    isLoading.value = true;
    var userId = await prefHandler.getUserToken();
    watchList.clear();
    watchListCopy.clear();
    ScannedRepo().getWatchList(
      data: {"PR_TOKEN": userId},
      urlStr: "content-api/scaned-book-list",
      codeType: "",
      onSuccess: (posts) {
        if (posts.isSuccess) {
          watchList.value = posts.resObject!;
          watchListCopy.value = posts.resObject!;
        } else {
          watchList.value = [];
          watchListCopy.value = [];
        }
        if (isGoBack) {
          Get.back();
        }
        isLoading.value = false;
        update();
      },
      onError: (error) {
        watchList.clear();
        watchListCopy.clear();
        isLoading.value = false;
      },
      beforeSend: () {},
    );
    // isLoading.value = false;
  }

  Future<void> setUserDetails() async {
    await loadSubject();
  }
}
