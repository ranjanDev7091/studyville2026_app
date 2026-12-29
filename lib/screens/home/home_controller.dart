

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';

import '../../constant/rs_u.dart';
import '../../db/cache/preference_handler.dart';
import '../../model/rs_books_model.dart';
import '../../rs_controller/rs_controller.dart';
import '../../rs_repo/rs_repo_list.dart';
import '../../utils/rs_l_t_s_am.dart';
import '../../utils/rs_m.dart';
import '../../widget/rs_t_i_b.dart';
import '../../widget/styles/rs_style.dart';
import '../rc_book_click_master/books_click_event_binding.dart';
import '../rc_book_click_master/books_click_event_view.dart';

class HomeController extends RsController {
  var userName = "".obs;
  RxInt count = 0.obs;
  List<Widget> changeContainer = [];
  final RxString sharedValue = "History".obs;

  RxString categoryID = "".obs;
  RxString classID = "".obs;
  RxString categoryName = "".obs;
  RxString className = "".obs;
  RxList<BooksData> booksData = <BooksData>[].obs;

  final RxBool isLoading = true.obs;
  final RxBool isTv = false.obs;
  final RxBool isBooks = true.obs;
  final RxInt videoCurrentCountNo = 1.obs;
  final RxInt pdfCuurenCountNo = 1.obs;
  final RxInt currentPage = 0.obs;
  final RxInt simulationCountNo = 1.obs;
  final RxInt flipCountNo = 1.obs;
  RxBool? isTg = false.obs;

  @override
  void onReady() async {
    isTg!.value = (await prefHandler.getTGShow())!;
  }

  void cycleContainer() {
    if (changeContainer.isNotEmpty) {
      count.value =
          (count.value + 1) %
          changeContainer.length;
    }
  }

  Widget container1() {
    count.value = 0;
    return Stack(
      children: [
        Positioned(
          right: 0,
          top: 20,
          child: Image.asset("assets/images/ellipse_img11.png"),
        ),
        Positioned(
          right: 30,
          top: 15,
          height: 217,
          width: 159,
          child: Image.asset("assets/images/boy_image.png"),
        ),
        Column(
          children: [
            Row(
              children: [
                Image.asset("assets/images/info.png"),
                const Text(
                  " Toggle to History for viewing your books",
                  style: TextStyle(
                    color: Color(0xff8F650F),
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const Spacer(),
            const Row(
              children: [
                Text(
                  "Uhh!!\nNo recent\nwatchings.",
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w900,
                    color: Color(0xffD69A1E),
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget container2() {
    return Stack(
      children: [
        Positioned(
          right: 0,
          top: 20,
          child: Image.asset("assets/images/ellipse_img11.png"),
        ),
        Positioned(
          right: -40,
          top: 45,
          height: 185,
          width: 272,
          child: Image.asset("assets/images/book_image.png"),
        ),
        Column(
          children: [
            Row(
              children: [
                Image.asset("assets/images/info.png"),
                const Text(
                  " Toggle to History for viewing your books",
                  style: TextStyle(
                    color: Color(0xff8F650F),
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const Spacer(),
            const Row(
              children: [
                Text(
                  "Wait\nLoading recent\nwatchings.",
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w900,
                    color: Color(0xffD69A1E),
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Future<void> setUserDetails() async {
    isTg!.value = (await prefHandler.getTGShow())!;
    categoryID.value = (await prefHandler.getCategoryId())!;
    categoryName.value = (await prefHandler.getCategoryName())!;
    className.value = (await prefHandler.getClassName())!;
    classID.value = (await prefHandler.getClassId())!;
    await getFavouriteList(isFavBook: isBooks.value);
    await RSRepo().checkAppUpdate();
  }

  @override
  void onInit() async {
    setUserDetails();
    super.onInit();
    changeContainer = [container1(), container2()];
    userName.value = (await prefHandler.getUserName()) ?? ""; //for dynamic name
  }

  List<Widget> getfavVideoList1(List<BooksData> value, BuildContext context) {
    List<Widget> videoWidget = List.empty(growable: true);
    if (isBooks.value) {
      for (var element in booksData.value) {
        videoWidget.add(
          InkWell(
            onTap: () {
              Get.to(
                () => BookClickEvent(element),
                binding: BookClickEventBinding(),
              );
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: CachedNetworkImage(
                imageUrl: element.prThumbURL!.isEmpty
                    ? element.prURL!.contains("http")
                          ? element.prURL!
                          : RSUrls.baseUrl(element.prURL!)
                    : element.prThumbURL!.contains("http")
                    ? element.prThumbURL!
                    : RSUrls.baseUrl(element.prThumbURL!),
                placeholder: (context, url) => Container(
                  color: Colors.white,
                  child: const Center(child: CircularProgressIndicator()),
                ),
                errorWidget: (context, url, error) =>
                    const Center(child: Icon(Icons.error, color: Colors.red)),
                fit: BoxFit.cover,
              ),
            ),
          ),
        );
      }
    } else {
      for (var element in value) {
        videoWidget.add(
          InkWell(
            onTap: () {
              Get.to(
                WatchVideoSingle(title: element.prName!, url: element.prURL!),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xffEED39D),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: ClipRRect(
                      child: CachedNetworkImage(
                        imageUrl: element.prThumbURL!.isEmpty
                            ? element.prURL!.contains("http")
                                  ? element.prURL!
                                  : RSUrls.baseUrl(element.prURL!)
                            : element.prThumbURL!.contains("http")
                            ? element.prThumbURL!
                            : RSUrls.baseUrl(element.prThumbURL!),
                        placeholder: (context, url) => Container(
                          color: Colors.white,
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        ),
                        errorWidget: (context, url, error) => const Center(
                          child: Icon(Icons.error, color: Colors.red),
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 4, left: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RSText(element.prName!, style: TStyle.f10_B.style),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }
      // videoWidget.addAll(getPdfList1(booksData.value, context));
    }

    return videoWidget;
  }


  Future<void> getVideoByScann(String res) async {
    isLoading.value = true;
    var userToken = await prefHandler.getUserToken();

    RSRepo().getPostQr(
      data: {"PR_TOKEN": userToken, "PR_QR_CODE": res.split("/").last},
      urlStr: "content-api/book-scan-by-qrcode",
      codeType: "CBT_BOOK",
      onSuccess: (posts) {
        if (posts.isSuccess) {
          Get.to(
            () => BookClickEvent(posts.resObject!),
            binding: BookClickEventBinding(),
          );
        }
        isLoading.value = false;
      },
      onError: (error) {
        isLoading.value = false;
      },
      beforeSend: () {},
    );
  }

  void onUpdateValue(String value) {
    sharedValue.value = value;
  }

  Future<void> updateFavourite(int id, String contentType) async {
    isLoading.value = true;
    String? token = await prefHandler.getUserToken();
    try {
      RSRepo().callApi(
        reqData: {
          "PR_TOKEN": token,
          "PR_CONTENT_TYPE": contentType,
          "PR_CONTENT_ID": id,
        },
        beforeSend: () {},
        onSuccess: (data) {
          if (data.isSuccess) {
            getFavouriteList(isFavBook: contentType == "book");
          }
        },
        onError: (error) => {},
      );
    } catch (e) {}
  }

  Future<void> getFavouriteList({required bool isFavBook}) async {
    isLoading.value = true;
    String? token = await prefHandler.getUserToken();
    try {
      booksData.value.clear();
      RSRepo().callBookApi(
        reqData: {
          "PR_TOKEN": token,
          "PR_CONTENT_TYPE": isFavBook ? "book" : "video",
        },
        beforeSend: () => {},
        onSuccess: (data) {
          if (data.isSuccess) {
            booksData.value = data.resObject!;
            isLoading.value = false;
          } else {
            RSLTSAM.showSnack(message: data.errorCause);
            isLoading.value = false;
          }
        },
        onError: (error) {
          isLoading.value = false;
          RSLTSAM.showSnack(message: error.toString());
        },
        isFavBook: isFavBook,
      );
    } catch (e) {
      print(e);
    }
  }

  Future<void> getRecentList({required bool isFavBook}) async {
    isLoading.value = true;
    String? token = await prefHandler.getUserToken();
    try {
      booksData.value.clear();
      RSRepo().callBookApiRecent(
        reqData: {
          "PR_TOKEN": token,
          "PR_CONTENT_TYPE": isFavBook ? "book" : "video",
        },
        beforeSend: () => {},
        onSuccess: (data) {
          if (data.isSuccess) {
            booksData.value = data.resObject!;
            isLoading.value = false;
          } else {
            RSLTSAM.showSnack(message: data.errorCause);
            isLoading.value = false;
          }
        },
        onError: (error) {
          isLoading.value = false;
          RSLTSAM.showSnack(message: error.toString());
        },
        isFavBook: isFavBook,
      );
    } catch (e) {
      print(e);
    }
  }

  bool getShowTG() {
    return isTg!.value;
  }
}
