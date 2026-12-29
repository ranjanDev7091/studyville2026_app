
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:swipable_stack/swipable_stack.dart';

import '../../cbt_api/cbt_api.dart';
import '../../constant/rs_u.dart';
import '../../db/cache/preference_handler.dart';
import '../../model/response.dart';
import '../../rs_repo/rs_repo_list.dart';
import 'chapter_list_model.dart';
import 'comment_list_model.dart';
import 'flash_card_list_model.dart';
class FlashController extends GetxController {
  RxInt prev = (-1).obs;
  RxInt next = 0.obs;
  RxBool isChanged = false.obs;

  final RxList<String?> bannerList = <String>[].obs;

  RxString categoryID = "".obs;
  RxInt bookID = 0.obs;
  RxString classID = "".obs;
  RxString categoryName = "".obs;
  RxString className = "".obs;
  RxBool isTv = false.obs;

  late final SwipableStackController cSwip;
  late final SwipableStackController cSwip1;
  RxInt leftPos = 0.obs;
  RxInt rightPos = 1.obs;

  TextEditingController remarkMessage = TextEditingController();

  final RxList<PrFlashCardDatum> subjectList = <PrFlashCardDatum>[].obs;
  final Rx<CommentListModel> commentList = CommentListModel().obs;
  final Rx<ChapterListModel> chapterVideo = ChapterListModel().obs;
  final RxList<PrFlashCardDatum> subjectListCopy = <PrFlashCardDatum>[].obs;
  final RxList<FlashTrackerModel> flashTracker = <FlashTrackerModel>[
    FlashTrackerModel(),
    FlashTrackerModel(),
    FlashTrackerModel(),
    FlashTrackerModel(),
    FlashTrackerModel(),
    FlashTrackerModel(),
    FlashTrackerModel(),
    FlashTrackerModel(),
    FlashTrackerModel(),
  ].obs;

  late BuildContext _context;

  final RxBool isLoading = true.obs;
  final RxInt flashCount = 1.obs;

  @override
  void onReady() async {
    await loadComment();
  }

  Future<void> loadComment({bool isGoBack = false}) async {
    isLoading.value = true;
    var token = await prefHandler.getUserToken();

    RSRepo().getCommentList(
      data: {'PR_TOKEN': token, "PR_BOOK_ID": bookID.value},
      urlStr: "mobile-api/comment-list-of-book",
      onSuccess: (posts) {
        if (posts.isSuccess) {
          commentList.value = posts.resObject!;
        }
        isLoading.value = false;
        update();
      },
      onError: (error) {
        isLoading.value = false;
      },
      beforeSend: () {},
    );
  }

  Future<void> loadChapter({bool isGoBack = false}) async {
    isLoading.value = true;
    var token = await prefHandler.getUserToken();

    RSRepo().getChapterVideo(
      data: {'PR_TOKEN': token, "PR_BOOK_ID": bookID.value},
      urlStr: "mobile-api/chapter-list-with-video",
      onSuccess: (posts) {
        if (posts.isSuccess) {
          chapterVideo.value = posts.resObject!;
        }
        isLoading.value = false;
        update();
      },
      onError: (error) {
        isLoading.value = false;
      },
      beforeSend: () {},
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
          onSuccess(ApiResponse(
              isSuccess: (data["DATA"].length > 0),
              errorCause: data["MESSAGE"] ?? "",
              resObject: ChapterListModel.fromJson(data)));
        } catch (e) {
          print(e.toString());
        }
      },
      onError: (error) => {onError(error)},
    );
  }


  Future<void> addComment({bool isGoBack = false, int pagenumber = 0}) async {
    isLoading.value = true;
    var token = await prefHandler.getUserToken();

    if (remarkMessage.text.isEmpty) {
      Get.snackbar(
        "Alert",
        "Please Enter Remark",
        colorText: Colors.white,
        backgroundColor: Colors.redAccent,
        icon: const Icon(Icons.add_alert),
      );
      return;
    }
    RSRepo().addComment(
      data: {
        'PR_TOKEN': token,
        "PR_BOOK": bookID.value,
        "PR_PAGE_NO": pagenumber,
        "PR_TYPE": "eBook",
        "PR_REMARKS": remarkMessage.text
      },
      urlStr: "mobile-api/comment-add",
      onSuccess: (posts) {
        if (posts.isSuccess) {
          Get.snackbar(
            "Alert",
            posts.errorCause,
            colorText: Colors.white,
            backgroundColor: Colors.green,
            icon: const Icon(Icons.add_alert),
          );
          Get.back();
        }
        isLoading.value = false;
        update();
      },
      onError: (error) {
        isLoading.value = false;

        Get.snackbar(
          "Alert",
          error.toString(),
          colorText: Colors.white,
          backgroundColor: Colors.redAccent,
          icon: const Icon(Icons.add_alert),
        );
      },
      beforeSend: () {},
    );
  }

  Future<void> setUserDetails(PrFlashCardDatum first) async {
    categoryID.value = (await prefHandler.getCategoryId())!;
    categoryName.value = (await prefHandler.getCategoryName())!;
    className.value = (await prefHandler.getClassName())!;
    classID.value = (await prefHandler.getClassId())!;
    bookID.value = first.prBook!;
    await loadChapter();
    await loadComment();
  }

  void _listenController() {
    isChanged.value = !isChanged.value;
  }

  @override
  void onInit() {
    cSwip = SwipableStackController()..addListener(_listenController);
    cSwip1 = SwipableStackController()..addListener(_listenController);
    super.onInit();
  }

  @override
  void onClose() {
    cSwip
      ..removeListener(_listenController)
      ..dispose();
    cSwip1
      ..removeListener(_listenController)
      ..dispose();
    super.onClose();
  }

  // static final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();

  void getDeviceInfo() async {
    // AndroidDeviceInfo androidInfo = await deviceInfoPlugin.androidInfo;
    isTv.value = MediaQuery.of(Get.context!).size.width > 700;
    // androidInfo.systemFeatures.contains('android.software.leanback');
  }

  void playAudio() {
    // AudioPlayer().play(AssetSource('audio/psge_flip_m.mp3'));
  }
}

class FlashTrackerModel {
  String chapterName;
  int pageNummber;
  String videoUrl;

  FlashTrackerModel(
      {this.chapterName = "", this.pageNummber = 0, this.videoUrl = ""});
}
