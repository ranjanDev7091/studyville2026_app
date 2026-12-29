

import 'package:flutter/cupertino.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:studyville/screens/my_watch_list/repo_watchlist.dart';
import 'package:studyville/screens/my_watch_list/watch_list_model.dart';

import '../../db/cache/preference_handler.dart';

class WatchListController extends GetxController {
  final RxInt isSelectedPosition = (-1).obs;
  final RxList<WatchListModel> watchList = <WatchListModel>[].obs;
  final RxList<WatchListModel> watchListCopy = <WatchListModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isTv = false.obs;

  @override
  void onReady() async {
    loadSubject();
  }


  Future<void> loadSubject({bool isGoBack = false}) async {
    isLoading.value = true;
    var userId = await prefHandler.getUserToken();
    watchList.clear();
    watchListCopy.clear();
    WatchListRepo().getWatchList(
      data: {"PR_TOKEN": userId},
      urlStr: "mobile-api/view-list",
      onSuccess: (posts) {
        if (posts!.isSuccess) {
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

  @override
  void onInit() {
    watchList.clear();
    setUserDetails();
    super.onInit();
  }

  void getDeviceInfo() async {
    isTv.value = MediaQuery.of(Get.context!).size.width > 700;
  }
}
