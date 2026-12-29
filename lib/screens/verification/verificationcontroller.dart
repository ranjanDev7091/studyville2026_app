import 'package:cached_network_image/cached_network_image.dart';
import 'package:studyville/model/category_model.dart';
import 'package:studyville/model/rs_books_model.dart';
import 'package:studyville/rs_repo/rs_repo_list.dart';
import 'package:studyville/screens/rc_book_click_master/books_click_event_binding.dart';
import 'package:studyville/screens/rc_book_click_master/books_click_event_view.dart';
import 'package:studyville/widget/rs_t_i_b.dart';
import 'package:dpad_container/dpad_container.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app_route/app_pages.dart';
import '../../constant/rs_m_c.dart';
import '../../constant/rs_u.dart';
import '../../db/cache/preference_handler.dart';
import '../../widget/styles/rs_style.dart';
import '../home/recent_model.dart';
import '../my_watch_list/watch_list_video.dart';
import '../scanned_data/scanned_model.dart';
import '../scanned_data/scanned_repo.dart';

class VerificationController extends GetxController {
  RxString userName = "".obs;
  RxString userPhone = "".obs;
  RxString userProfileImg = "".obs;
  RxInt count = 0.obs;
  List<Widget> changeContainer = [];
  RxBool isLoading = false.obs;
  var bannerList = <Map<String, String>>[].obs;
  final RxString sharedValue = "Books".obs;
  final RxBool isBooks = true.obs;
  final RxList<BooksData> videoList = <BooksData>[].obs;
  final RxList<BooksData> pdfList = <BooksData>[].obs;
  final RxList<BooksData> recentBooks = <BooksData>[].obs;
  final RxList<BooksData> watchList = <BooksData>[].obs;
  final RxList<BooksData> watchListCopy = <BooksData>[].obs;

  @override
  void onInit() async {
    super.onInit();

    changeContainer = [container1(), container2(), container3()];
    // count.value++;
    userName.value = (await prefHandler.getUserName()) ?? "";
    userPhone.value = (await prefHandler.getMobile()) ?? "";
    userProfileImg.value = (await prefHandler.getUserImage()) ?? "";
  }

  void cycleContainer() {
    if (changeContainer.isNotEmpty) {
      count.value = (count.value + 1) % changeContainer.length;
    }
  }

  Widget container1() {
    return Stack(
      children: [
        Positioned(
          right: 0,
          top: 20,
          child: Image.asset("assets/images/ellipse_img7.png"),
        ),
        Positioned(
          right: 50,
          top: 50,
          child: Image.asset("assets/images/boy_image.png"),
        ),
        const SizedBox(
          width: 400,
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Text(
              "Uhh!!\nYou haven't read\nany book in\nrecent.",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w900,
                color: Color(0xffD69A1E),
              ),
            ),
          ),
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
          child: Image.asset("assets/images/ellipse_img7.png"),
        ),
        Positioned(
          right: 50,
          top: 50,
          child: Image.asset("assets/images/book_image.png"),
        ),
        const SizedBox(
          width: 400,
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Text(
              "Wait\nLoading results\nof your recent\nwatchings.",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w900,
                color: Color(0xffD69A1E),
              ),
            ),
          ),
        ),
        const Positioned(
          bottom: 150,
          left: 170,
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(
              Color(0xff8F650F),
            ), // Customize color
            strokeWidth: 4.0, // Customize thickness
          ),
        ),
      ],
    );
  }

  Widget container3() {
    // Generate a list of GlobalKeys for tracking widget positions
    final List<GlobalKey> keys = List.generate(10, (index) => GlobalKey());

    // To track the selected index for icon change
    ValueNotifier<int?> selectedIndexNotifier = ValueNotifier<int?>(null);

    return ValueListenableBuilder<int?>(
      valueListenable: selectedIndexNotifier,
      builder: (context, selectedIndex, child) {
        return ListView.builder(
          itemCount: 10,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8.0, right: 12),
              child: Container(
                height: 110,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: const Color(0xffF5E6C7),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 10,
                      child: Image.asset("assets/images/video_img.png"),
                    ),
                    Positioned(
                      left: 180,
                      child: SizedBox(
                        height: 100,
                        width: 190,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8.0,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xff8F650F),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    "Part ${index + 1}",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 2),
                                Text(
                                  "Chapter ${index + 1}",
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                    height: 1.2,
                                  ),
                                ),
                                const SizedBox(width: 28),
                                InkWell(
                                  key: keys[index], // GlobalKey for positioning
                                  onTap: () {
                                    // Toggle the selected index for icon change
                                    if (selectedIndex == index) {
                                      selectedIndexNotifier.value = null;
                                    } else {
                                      selectedIndexNotifier.value = index;

                                      // Get the position of the tapped icon
                                      final RenderBox renderBox =
                                          keys[index].currentContext!
                                                  .findRenderObject()
                                              as RenderBox;
                                      final Offset position = renderBox
                                          .localToGlobal(Offset.zero);

                                      // Show custom popup menu
                                      showMenu(
                                        context: context,
                                        position: RelativeRect.fromLTRB(
                                          position.dx,
                                          position.dy + renderBox.size.height,
                                          MediaQuery.of(context).size.width -
                                              position.dx -
                                              renderBox.size.width,
                                          0,
                                        ),
                                        items: <PopupMenuEntry<String>>[
                                          // PopupMenuItem<String>(
                                          //   value: 'Favourite',
                                          //   child: Row(
                                          //     children: [
                                          //       Icon(Icons.favorite_border, color: Colors.white, size: 24),
                                          //       SizedBox(width: 10),
                                          //       Text(
                                          //         'Save to Favourite',
                                          //         style: TextStyle(
                                          //           color: Colors.white,
                                          //           fontSize: 12,
                                          //           fontWeight: FontWeight.w600,
                                          //         ),
                                          //       ),
                                          //     ],
                                          //   ),
                                          // ),
                                          const PopupMenuItem<String>(
                                            value: 'hh',
                                            child: Divider(
                                              color: Colors.white,
                                              thickness: 3,
                                            ),
                                            //child: Container(color: Colors.white, height: 5,),
                                          ),
                                          const PopupMenuItem<String>(
                                            value: 'Remove',
                                            child: Row(
                                              children: [
                                                Icon(
                                                  Icons.delete_outline,
                                                  color: Colors.white,
                                                  size: 24,
                                                ),
                                                SizedBox(width: 10),
                                                Text(
                                                  'Remove from Recent',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                        color: const Color(0xff8F650F),
                                      ).then((value) {
                                        if (value == 'Favourite') {
                                          print('Save to Favourite clicked');
                                        } else if (value == 'hh') {
                                          // print('Remove from Recent clicked');
                                        } else if (value == 'Remove') {
                                          print('Remove from Recent clicked');
                                        }
                                        // Reset the icon when the menu is dismissed
                                        selectedIndexNotifier.value = null;
                                      });
                                    }
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                      left: 8,
                                      right: 8,
                                      top: 8,
                                    ),
                                    child: Icon(
                                      selectedIndex == index
                                          ? Icons.close
                                          : Icons.more_vert,
                                      color: const Color(0xff8F650F),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const Row(
                              children: [
                                Text(
                                  "अपना घर",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xff8F650F),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            const Row(
                              children: [
                                Text(
                                  "Tarang\nCL Series",
                                  style: TextStyle(fontSize: 12),
                                ),
                                SizedBox(width: 25),
                                Text(
                                  "\n 03:15 minutes",
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 30,
                      right: 4,
                      child: Container(
                        height: 30,
                        width: 80,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: const Color(0xffCCAD6E),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset("assets/images/recent_book_icon.png"),
                            const Text(
                              " Recently\n watched",
                              style: TextStyle(
                                fontSize: 10,
                                height: 1,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void loadBannerList() {
    bannerList.value = [
      {
        'prUrl':
            'https://study-ville.studyvilleonline.in/media/cbt-data/banner-1.png',
      },
      {
        'prUrl':
            'https://study-ville.studyvilleonline.in/media/cbt-data/banner-2.png',
      },
      {
        'prUrl':
            'https://study-ville.studyvilleonline.in/media/cbt-data/banner-3.png',
      },
    ];
  }

  void onUpdateValue(String value) async {
    //await loadRecent();
    sharedValue.value = value;
    // if ("Books" == value) {
    //   isBooks.value = true;
    // } else {
    //   isBooks.value = false;
    // }
  }

  Future<void> loadRecent({bool isGoBack = false}) async {
    isLoading.value = true;
    // var classId = await prefHandler.getClassId();
    var token = await prefHandler.getUserToken();
    RSRepo().getPostsListByUrlRecent(
      data: {"PR_APP_VERSION": RSConfig.appVersionDisplay, "PR_TOKEN": token},
      // urlStr: "recent-data-list",
      urlStr: "mobile-api/recent-data",
      codeType: "",
      onSuccess: (posts) {
        if (posts.isSuccess) {
          videoList.value.clear();
          pdfList.value.clear();
          videoList.value = posts.resObject!.prVodeoData!;
          pdfList.value = posts.resObject!.prPdfData!;
          recentBooks.value = posts.resObject!.recentBooks!;
        } else {
          videoList.value = [];
          pdfList.value = [];
        }

        if (isGoBack) {
          Get.back();
        }
        isLoading.value = false;
        update();
      },
      onError: (error) {
        // loadSubject();
        videoList.value.clear();
        pdfList.value.clear();
        isLoading.value = false;
        // update();
        // print("Error");
        // loadSubject();
      },
      beforeSend: () {},
    );
    isLoading.value = false;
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

  Future<void> getVideoByScann(String res) async {
    isLoading.value = true;
    //Get.toNamed(Routes.HOME_MOBILE);
    var userToken = await prefHandler.getUserToken();
    RSRepo().getPostQr(
      data: {"PR_TOKEN": userToken, "PR_QR_CODE": res.split("/").last},
      urlStr: "content-api/book-scan-by-qrcode",
      codeType: "",
      onSuccess: (posts) {
        if (posts.isSuccess) {
          //Get.toNamed(Routes.HOME_MOBILE);
          //Get.back();
          isLoading.value = false;
          Get.to(
            () => BookClickEvent(posts.resObject!),
            binding: BookClickEventBinding(),
          );
        } else {
          Get.toNamed(Routes.SCANFAIL);
          isLoading.value = false;
        }
        isLoading.value = false;
      },
      onError: (error) {
        Get.toNamed(Routes.SCANFAIL);
        isLoading.value = false;
      },
      beforeSend: () {},
    );
  }

  List<Widget> getVideoList1(List<PrVodeoDatum> value, BuildContext context) {
    List<Widget> videoWidget = List.empty(growable: true);
    if (isBooks.value) {
      for (var element in recentBooks.value) {
        videoWidget.add(
          DpadContainer(
            onClick: () {
              Get.to(
                () => BookClickEvent(element),
                binding: BookClickEventBinding(),
              );
            },
            onFocus: (bool isFocused) {},
            child: InkWell(
              onTap: () {
                Get.to(
                  () => BookClickEvent(element),
                  binding: BookClickEventBinding(),
                );
              },
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.grey.shade100,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(
                      child: Container(
                        height: 150,
                        width: 150,
                        color: Colors.grey.shade50,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            ClipRRect(
                              child: Container(
                                // width: 150,
                                // margin: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10.0),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      element.prURL!.contains("http")
                                          ? element.prURL!
                                          : RSUrls.cbtBaseUrl(element.prURL!),
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }
    } else {
      for (var element in value) {
        videoWidget.add(
          DpadContainer(
            onClick: () {
              Get.to(
                VideoWatchScreen(
                  title: element.prName!,
                  url: element.prVideoUrl!,
                ),
              );
            },
            onFocus: (bool isFocused) {},
            child: InkWell(
              onTap: () {
                Get.to(
                  VideoWatchScreen(
                    title: element.prName!,
                    url: element.prVideoUrl!,
                  ),
                );
              },
              child: Container(
                margin: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.red.shade50,
                      offset: const Offset(0.5, 0.5), //Offset
                      blurRadius: 5.0,
                      spreadRadius: 1.0,
                    ), //BoxShadow
                    const BoxShadow(
                      color: Colors.white,
                      offset: Offset(0.0, 0.0),
                      blurRadius: 0.0,
                      spreadRadius: 0.0,
                    ), //BoxShadow
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GetPlatform.isWindows ||
                            GetPlatform.isWeb ||
                            GetPlatform.isDesktop ||
                            GetPlatform.isWindows
                        ? SizedBox(
                            height: 150,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                ClipRRect(
                                  child: Container(
                                    width: 150,
                                    // margin: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10.0),
                                      image: DecorationImage(
                                        image: NetworkImage(
                                          RSUrls.cbtBaseUrl(
                                            element.prBook!.prIcon!,
                                          ),
                                        ),
                                        fit: BoxFit.fitHeight,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : SizedBox(
                            height: 130,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                ClipRRect(
                                  child: Container(
                                    width: double.maxFinite,
                                    margin: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10.0),
                                      image: DecorationImage(
                                        image: CachedNetworkImageProvider(
                                          /*
                                      YoutubePlayer.getThumbnail(
                                          videoId: YoutubePlayer.convertUrlToId(
                                                  element.prVideoUrl!) ??
                                              '')*/
                                          "",
                                        ),
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                                ),
                                const Visibility(
                                  visible: true,
                                  child: Icon(
                                    Icons.play_circle_outline,
                                    color: Colors.white,
                                    size: 35,
                                  ),
                                ),
                              ],
                            ),
                          ),
                    Visibility(
                      visible: GetPlatform.isAndroid,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 4, left: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RSText(element.prName!, style: TStyle.f10_B.style),
                            RSText(
                              element.prBook!.prName!,
                              style: TStyle.f10_S.style,
                              maxLine: 2,
                            ),
                            RSText(
                              element.prCategory!.prName!,
                              style: TStyle.f10_B.style,
                              maxLine: 2,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }
      videoWidget.addAll(getPdfList1(pdfList.value, context));
    }

    return videoWidget;
  }

  List<Widget> getPdfList1(List<BooksData> value, BuildContext context) {
    List<Widget> videoWidget = List.empty(growable: true);
    for (var element in value) {
      videoWidget.add(
        DpadContainer(
          onClick: () {
            Get.to(
              () => BookClickEvent(element),
              binding: BookClickEventBinding(),
            );
          },
          onFocus: (bool isFocused) {},
          child: InkWell(
            onTap: () {
              Get.to(
                () => BookClickEvent(element),
                binding: BookClickEventBinding(),
              );
            },
            child: Container(
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.red.shade50,
                    offset: const Offset(0.5, 0.5), //Offset
                    blurRadius: 5.0,
                    spreadRadius: 1.0,
                  ), //BoxShadow
                  const BoxShadow(
                    color: Colors.white,
                    offset: Offset(0.0, 0.0),
                    blurRadius: 0.0,
                    spreadRadius: 0.0,
                  ), //BoxShadow
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 0.0, right: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 124,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          ClipRRect(
                            child: Container(
                              width: double.maxFinite,
                              // margin: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.0),
                                image: DecorationImage(
                                  image: NetworkImage(
                                    RSUrls.baseUrl(element!.prURL!),
                                  ),
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 2.0),
                            child: RSText(
                              element.prName ?? "",
                              style: TStyle.f10_B.style,
                            ),
                          ),
                          // RSText(
                          //   element.prBook?.prName ?? "",
                          //   style: TStyle.f10_S.style,
                          //   maxLine: 1,
                          // ),
                          // RSText(
                          //   element.prCategory?.prName ?? "",
                          //   style: TStyle.f10_S.style,
                          //   maxLine: 1,
                          // ),
                          // RSText(
                          //   element.prDescription ?? "",
                          //   style: TStyle.f10_S.style,
                          //   maxLine: 2,
                          // ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    return videoWidget;
  }
}
