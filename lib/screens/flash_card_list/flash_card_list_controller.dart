


import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:studyville/screens/flash_card_list/page_flas.dart';
import 'package:studyville/screens/flash_card_list/repo_flash.dart';

import '../../db/cache/preference_handler.dart';
import 'flash_card_list_model.dart';

class FlashCardGridController extends GetxController {
  final RxInt isSelectedPosition = (-1).obs;
  final RxList<FlashCardGridModel> flashCardList = <FlashCardGridModel>[].obs;
  final RxList<FlashCardGridModel> flashCardListCopy =
      <FlashCardGridModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onReady() async {}


  Future<void> loadSubject({bool isGoBack = false}) async {
    isLoading.value = true;
    var token = await prefHandler.getUserToken();
    flashCardList.clear();
    flashCardListCopy.clear();
    FlashNewsRepo().getFlashCardGrid(
      data: {
        "PR_TOKEN": token,
      },
      urlStr: "mobile-api/flash-grid",
      onSuccess: (posts) {
        if (posts.isSuccess) {
          flashCardList.value = posts.resObject!;
          flashCardListCopy.value = posts.resObject!;
        } else {
          flashCardList.value = [];
        }
        if (isGoBack) {
          Get.back();
        }
        isLoading.value = false;
        update();
      },
      onError: (error) {
        flashCardList.clear();
        isLoading.value = false;
      },
      beforeSend: () {},
    );
    // isLoading.value = false;
  }

  Future<void> loadSubjectClick(
      {bool isGoBack = false, String bookID = ""}) async {
    isLoading.value = true;
    var token = await prefHandler.getUserToken();
    flashCardList.clear();
    flashCardListCopy.clear();
    FlashNewsRepo().getFlashCardGrid(
      data: {
        "PR_BOOK_ID": bookID,
        "PR_TOKEN": token,
      },
      urlStr: "mobile-api/flash-grid",
      onSuccess: (posts) {
        if (posts.isSuccess) {
          Get.to(FlashPage(
                  flashCardsList: posts.resObject!.first.prFlashCardData!))!
              .then((value) => {loadSubject()});
        } else {
          flashCardList.value = [];
        }
        if (isGoBack) {
          Get.back();
        }
        isLoading.value = false;
        update();
      },
      onError: (error) {
        flashCardList.clear();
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
    flashCardList.clear();
    setUserDetails();
    super.onInit();
  }
}
