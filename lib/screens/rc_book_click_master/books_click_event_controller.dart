import 'dart:async';
import 'dart:core';
import 'dart:io';

import 'package:cached_video_player_plus/cached_video_player_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:studyville/screens/application_tg/application_tg_activity.dart';
import 'package:studyville/widget/styles/rs_style.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_ticket_provider_mixin.dart';
import 'package:pod_player/pod_player.dart';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';

import '../../app_route/app_pages.dart';
import '../../constant/rs_c.dart';
import '../../constant/rs_im.dart';
import '../../constant/rs_u.dart';
import '../../db/cache/preference_handler.dart';
import '../../model/book_click_e_model.dart';
import '../../model/book_content_data.dart';
import '../../model/rs_books_model.dart';
import '../../rs_controller/rs_controller.dart';
import '../../rs_repo/rs_repo_list.dart';
import '../../utils/rs_l_t_s_am.dart';
import '../../widget/rs_t_i_b.dart';
import '../cbt_webview/cbt_webview.dart';
import '../flash_card_list/flash_card_list_model.dart';
import '../player/binding/mobile_video_player_binding.dart';
import '../player/view/mobile_video_player_view.dart';
import '../scanned_data/scanned_controller.dart';
import '../scanned_data/scanned_repo.dart';
import 'books_click_event_binding.dart';
import 'books_click_event_view.dart';

class BookClickEventController extends RsController
    with GetSingleTickerProviderStateMixin {
  final RxBool isLoading = false.obs;
  final RxBool isBtnLoading = false.obs;
  final RxBool isAdd = false.obs;
  final RxBool isLoaderVideo = false.obs;
  //final RxBool isFavVideo = false.obs;
  final RxBool isVideoRotation = false.obs;
  final RxInt videoSelected = 0.obs;
  final RxInt currentPage = 1.obs;
  final RxBool isView = true.obs;
  late AnimationController animationController;
  late Animation<double> animation;
  final RxList<BookClickEventModelItem> desDataList =
      <BookClickEventModelItem>[].obs;
  final RxString title = "".obs;
  final RxInt isSelectedPosition = 10000.obs;
  Rx<BookContentData?> vcbTechModel = BookContentData().obs;
  RxBool isTv = false.obs;
  BooksData? cbtCommonModel;
  RxString userName = "".obs;
  RxString userPhone = "".obs;
  RxString userProfileImg = "".obs;
  BuildContext? mContext;
  RxBool? isTg = false.obs;
  final RxMap<int, bool> isFavVideo = <int, bool>{}.obs;

  List<Book> recentlyScannedBooks = List<Book>.empty(growable: true);

  @override
  void onReady() async {
    super.onReady();

    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    animation = Tween<double>(begin: -8, end: 8).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
    );

    animationController.repeat(reverse: true);
    userName.value = (await prefHandler.getUserName()) ?? "";
    userPhone.value = (await prefHandler.getMobile()) ?? "";
    userProfileImg.value = (await prefHandler.getUserImage()) ?? "";
    isTg!.value = (await prefHandler.getTGShow())!;
  }

  @override
  void onClose() {
    animationController.dispose();
    player?.dispose();
    passCodeController.dispose();
    super.onClose();
  }

  Future<void> getVideoByScann(String res) async {
    isLoading.value = true;

    var token = await prefHandler.getLoginToken();

    print("SCAN TOKEN => $token");

    RSRepo().getPostQr(
      data: {"PR_TOKEN": token ?? "", "PR_QR_CODE": res.split("/").last},

      urlStr: "content-api/book-scan-by-qrcode",

      codeType: "",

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

        print(error);
      },

      beforeSend: () {},
    );
  }

  bool getShowTG() {
    return isTg!.value;
  }

  bool get isAdviserAiEnabled => vcbTechModel.value?.prAiIsActive ?? false;

  void onAiAdvisorTap() {
    final newPkgId = vcbTechModel.value?.prNewPackageId ?? 0;
    final fallbackBookId = cbtCommonModel?.prBookId ?? cbtCommonModel?.prID ?? 0;
    final targetBookId = newPkgId > 0 ? newPkgId : fallbackBookId;

    if (targetBookId == 0) {
      RSLTSAM.showSnack(message: "AI Advisor Data Not Available");
      return;
    }

    Get.toNamed(
      Routes.AI_CHAPTERS,
      arguments: {
        "bookId": targetBookId.toString(),
        "bookName": cbtCommonModel?.prName ?? "",
      },
    );
  }


  Future<void> loadDesignation(
    BooksData bookData,
    BuildContext context, {
    bool isGoBack = false,
  }) async {
    cbtCommonModel = bookData;
    mContext = context;

    isLoading.value = true;

    desDataList.clear();
    vcbTechModel.value = BookContentData();

    final data = await getRestApi();
    vcbTechModel.value = data ?? BookContentData();

    final videos = vcbTechModel.value?.prVideoData ?? [];

    print("VIDEO LENGTH => ${videos.length}");
    print("EBOOK URL => ${vcbTechModel.value?.prEbookUrl}");

    desDataList.assignAll([
      BookClickEventModelItem(
        id: 1,
        title: "Watch Video",
        image: RSIMethod.video,
        subtitle: "",
        enabled: videos.isNotEmpty,
      ),
      BookClickEventModelItem(
        id: 2,
        title: "Flip Book",
        image: RSIMethod.pdf,
        subtitle: "",
        enabled: (vcbTechModel.value?.prEbookUrl ?? "").isNotEmpty,
      ),
      BookClickEventModelItem(
        id: 3,
        title: "Self Evaluate",
        image: RSIMethod.activity,
        subtitle: "",
        enabled: (vcbTechModel.value?.prActivityUrl ?? "").isNotEmpty,
      ),
      BookClickEventModelItem(
        id: 4,
        title: "TG",
        image: RSIMethod.tg,
        subtitle: "(Test Generator)",
        enabled: (vcbTechModel.value?.prTgUrl ?? "").isNotEmpty,
      ),
    ]);

    desDataList.refresh();
    isLoading.value = false;
    update();
  }


  Future<BookContentData?> getRestApi() async {
    final completer = Completer<BookContentData?>();

    try {
      if (cbtCommonModel == null) {
        completer.complete(null);
        return completer.future;
      }

      final token = await prefHandler.getLoginToken();
      final bookId = cbtCommonModel!.prBookId ?? cbtCommonModel!.prID ?? 0;

      OnLineLearnRepo().getCBData(
        data: {
          "PR_TOKEN": token ?? "",
          "PR_BOOK_ID": bookId,
          "PR_APP_KEY": "studyville",
        },
        urlStr: RSUrls.book_content_data,
        beforeSend: () {},
        onSuccess: (posts) {
          if (posts.isSuccess && posts.resObject != null) {
            completer.complete(posts.resObject!);
          } else {
            completer.complete(null);
          }
        },
        onError: (error) {
          completer.complete(null);
        },
      );
    } catch (e) {
      completer.complete(null);
    }

    return completer.future;
  }

  void onUpdateListClick(int index, {required bool isView}) async {
    switch (desDataList[index].id) {
      case 1:
        final videos = vcbTechModel.value?.prVideoData ?? [];

        if (videos.isNotEmpty) {
          final videoList = videos.map((e) {
            return {
              "title": e.prTitle ?? "",
              "thumb": cbtCommonModel?.prURL ?? "",
              "video": e.prVideoUrl ?? "",
              "id": e.prID ?? 0,
            };
          }).toList();

          if (kIsWeb) {
            Get.to(
                  () => VideoPlayerView(
                title: cbtCommonModel?.prName ?? "",
                videos: videoList,
              ),
            );
          } else {
            Get.to(
                  () => const MobileVideoPlayerView(),
              binding: MobileVideoPlayerBinding(
                title: cbtCommonModel?.prName ?? "",
                videos: videoList,
              ),
            );
          }
        } else {
          RSLTSAM.showSnack(message: "Video Data Not Available");
        }
        break;

      // case 2:
      //   if ((vcbTechModel.value?.prEbookUrl ?? "").isNotEmpty) {
      //     Get.to(() => CbtWebView(url: vcbTechModel.value!.prEbookUrl!));
      //   } else {
      //     RSLTSAM.showSnack(message: "Flipbook Data Not Available");
      //   }
      //
      //   break;

      // case 2:
      //
      //   final bookId =
      //       cbtCommonModel?.prBookId ??
      //           cbtCommonModel?.prID ??
      //           0;
      //
      //   saveTrackerAPI(0, bookId);
      //
      //   if ((vcbTechModel.value?.prEbookUrl ?? "").isNotEmpty) {
      //     // Get.to(
      //     //       () => CbtWebView(
      //     //     url: vcbTechModel.value!.prEbookUrl!,
      //     //   ),
      //     // );
      //     Get.to(() => CbtWebView(
      //       url: vcbTechModel.value!.prEbookUrl!,
      //       title: "Flip Book",
      //     ));
      //
      //   }

      case 2:

        final bookId =
            cbtCommonModel?.prBookId ??
                cbtCommonModel?.prID ??
                0;

        saveTrackerAPI(0, bookId);

        if ((vcbTechModel.value?.prEbookUrl ?? "").isNotEmpty) {
          // Get.to(
          //       () => CbtWebView(
          //     url: vcbTechModel.value!.prEbookUrl!,
          //         title: (cbtCommonModel?.prName ?? "").length >20
          //             ? "${(cbtCommonModel?.prName ?? "").substring(0, 20)}..."
          //             : (cbtCommonModel?.prName ?? ""),
          //   ),
          // );

          Get.to(
                () => PdfViewPage(
              url: vcbTechModel.value!.prEbookUrl!,
              title: cbtCommonModel?.prName ?? "",
            ),
          );
        } else {
          RSLTSAM.showSnack(message: "Flipbook Data Not Available");
        }

        break;


      case 3:
        if ((vcbTechModel.value?.prActivityUrl ?? "").isNotEmpty) {
          Get.to(() => PdfViewPage(
              url: vcbTechModel.value!.prActivityUrl!,
              title: cbtCommonModel?.prName ?? "Self Evaluate",));
        } else {
          RSLTSAM.showSnack(message: "Self Evaluation Data Not Available");
        }

        break;

      case 4:
        if ((vcbTechModel.value?.prTgUrl ?? "").isNotEmpty) {
          showTGDialog();
        } else {
          RSLTSAM.showSnack(message: "TG Data Not Available");
        }

        break;
    }
  }

  void showTGDialog() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),

        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              RSText(
                "Pass Code Window",
                style: TStyle.f20_B.styleWith(
                    fontWeight: FontWeight.w900),
              ),

              const SizedBox(height: 20),

              subject_widget(),

              const SizedBox(height: 20),

               submit_button(),
            ],
          ),
        ),
      ),
    );
  }

  // Future<void> getRestApi() async {
  //   isLoading.value = true;
  //   var token = await prefHandler.getUserToken();
  //   OnLineLearnRepo().getCBData(
  //     data: {
  //       "PR_TOKEN": token,
  //       // "PR_BOOK_ID": cbtCommonModel?.prBookId,
  //       "PR_BOOK_ID": cbtCommonModel!.prID ?? 0,
  //       // "PR_BOOK_ID": 1340,
  //     },
  //
  //     urlStr: RSUrls.book_content_data,
  //     codeType: "",
  //     onSuccess: (posts) {
  //       if (posts.isSuccess) {
  //         vcbTechModel.value = posts.resObject!;
  //         isLoading.value = false;
  //       }
  //
  //       isLoading.value = false;
  //     },
  //     onError: (error) {
  //       isLoading.value = false;
  //     },
  //     beforeSend: () {},
  //   );
  // }

  final RxList<BooksData> watchList = <BooksData>[].obs;
  final RxList<BooksData> watchListCopy = <BooksData>[].obs;
  RxBool isListempty = false.obs;

  Future<void> loadSubject({bool isGoBack = false}) async {
    // isLoading.value = true;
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
          recentlyScannedBooks = List.generate(watchList.value.length, (index) {
            return Book(
              watchList.value[index].prURL!,
              watchList.value[index].prName!,
              watchList.value[index]!.prName!,
            );
          });
          isListempty.value = false;
        } else {
          isListempty.value = true;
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

  // -

  Future<void> addFav({String type = "book"}) async {
    isLoading.value = true;

    String? token = await prefHandler.getUserToken();

    final contentId = cbtCommonModel?.prBookId ?? cbtCommonModel?.prID ?? 0;

    print("FAV CONTENT ID => $contentId");

    try {
      AddFavRepo().callApi(
        reqData: {
          "PR_TOKEN": token,

          "PR_CONTENT_TYPE": type,

          "PR_CONTENT_ID": contentId,
        },

        beforeSend: () {},

        onSuccess: (data) {
          // if (data.isSuccess) {
          //
          //   isLoading.value = false;
          //
          //   getRestApi();
          //
          // }
          if (data.isSuccess) {
            cbtCommonModel?.prIsFav = !(cbtCommonModel?.prIsFav ?? false);

            update();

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
      );
    } catch (e) {
      isLoading.value = false;

      print(e);
    }
  }

  // Future<void> addVideoFav(int videoId) async {
  //   String? token = await prefHandler.getUserToken();
  //
  //   AddFavRepo().callApi(
  //     reqData: {
  //       "PR_TOKEN": token,
  //       "PR_CONTENT_TYPE": "video",
  //       "PR_CONTENT_ID": videoId,
  //     },
  //     beforeSend: () {},
  //
  //     onSuccess: (data) {
  //       if (data.isSuccess) {
  //         isFavVideo[videoId] = !(isFavVideo[videoId] ?? false);
  //
  //         isFavVideo.refresh();
  //
  //         print("VIDEO FAV ID => $videoId");
  //       }
  //     },
  //
  //     onError: (error) {
  //       print(error);
  //     },
  //   );
  // }

  // void onUpdateListClick(int index, {required bool isView}) async {
  //   // if (desDataList.value[index].id == 1) {
  //   //   if (vcbTechModel.value!.prVideoData!.isNotEmpty) {
  //   //     Get.to(
  //   //       WatchVideo(
  //   //         title:
  //   //             "${cbtCommonModel!.prName!}\n${vcbTechModel.value!.prClass!.prName!}(${vcbTechModel.value!.prcategory!.prName!})",
  //   //       ),
  //   //
  //   //     );
  //   //   } else {
  //   //     RSLTSAM.showSnack(
  //   //       message: "Video Data Not Available",
  //   //       contentType: ContentType.failure,
  //   //     );
  //   //   }
  //   // }
  //
  //   if (desDataList.value[index].id == 1) {
  //     final videos = vcbTechModel.value?.prVideoData ?? [];
  //
  //     if (videos.isNotEmpty) {
  //       Get.to(
  //             () => VideoPlayerView(
  //           title: cbtCommonModel?.prName ?? "",
  //           videos: videos.map((e) {
  //             return {
  //               "title": e.prTitle ?? "",
  //               "thumb": cbtCommonModel?.prURL ?? "",
  //               "video": e.prVideoUrl ?? "",
  //               "id": e.prID ?? 0,
  //             };
  //           }).toList(),
  //         ),
  //       );
  //     } else {
  //       RSLTSAM.showSnack(
  //         message: "Video Data Not Available",
  //         contentType: ContentType.failure,
  //       );
  //     }
  //   }
  //
  //   else if (desDataList.value[index].id == 2) {
  //     if (vcbTechModel.value!.prEbookUrl!.isNotEmpty) {
  //       Get.to(CbtWebView(url: vcbTechModel.value!.prEbookUrl!));
  //     } else {
  //       RSLTSAM.showSnack(
  //         message: "Flipbook Data Not Available",
  //         contentType: ContentType.failure,
  //       );
  //     }
  //   } else if (desDataList.value[index].id == 3) {
  //     if (vcbTechModel.value!.prEbookUrl!.isNotEmpty) {
  //       Get.to(CbtWebView(url: vcbTechModel.value!.prActivityUrl!));
  //     } else {
  //       RSLTSAM.showSnack(
  //         message: "Self Evaluation Data Not Available",
  //         contentType: ContentType.failure,
  //       );
  //     }
  //   } else if (desDataList.value[index].id == 4) {
  //     showDialog(
  //       context: Get.context!,
  //       builder: (BuildContext context) {
  //         return Dialog(
  //           backgroundColor: const Color(0xffF5E6C7),
  //           shape: RoundedRectangleBorder(
  //             borderRadius: BorderRadius.circular(12),
  //           ),
  //           child: Padding(
  //             padding: const EdgeInsets.all(12),
  //             child: SingleChildScrollView(
  //               child: Column(
  //                 mainAxisSize: MainAxisSize.min,
  //                 children: [
  //                   //SizedBox(height: 22),
  //                   Row(
  //                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //                     children: [
  //                        Text(
  //                         "Pass Code Window",
  //                         style: TextStyle(
  //                           color: RSColor.dark,
  //                           fontWeight: FontWeight.w900,
  //                           fontSize: 22,
  //                         ),
  //                       ),
  //                       const SizedBox(width: 5),
  //                       GestureDetector(
  //                         onTap: () {
  //                           Get.back();
  //                         },
  //                         child:  CircleAvatar(
  //                           backgroundColor: RSColor.dark,
  //                           radius: 15,
  //                           child: Icon(
  //                             Icons.close,
  //                             color: RSColor.light,
  //                             size: 20,
  //                           ),
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                   const SizedBox(height: 16),
  //                   subject_widget(),
  //                   const SizedBox(height: 4),
  //                   const SizedBox(height: 20),
  //                   submit_button(),
  //                 ],
  //               ),
  //             ),
  //           ),
  //         );
  //       },
  //     );
  //   }
  // }

  Future<void> addVideoFav(int videoId) async {
    String? token = await prefHandler.getUserToken();

    AddFavRepo().callApi(
      reqData: {
        "PR_TOKEN": token,
        "PR_CONTENT_TYPE": "video",
        "PR_CONTENT_ID": videoId,
      },
      beforeSend: () {},

      onSuccess: (data) async {
        if (data.isSuccess) {

          final msg = data.errorCause.toString().toLowerCase();

          if (msg.contains("removed")) {
            isFavVideo[videoId] = false;
          } else {
            isFavVideo[videoId] = true;
          }

          isFavVideo.refresh();

          if (Get.isRegistered<ScannedController>()) {
            final scanned = Get.find<ScannedController>();

            await scanned.loadFavouriteBooks();
          }

          print("VIDEO FAV ID => $videoId");
        }
      },

      onError: (error) {
        print(error);
      },
    );
  }

  TextEditingController passCodeController = TextEditingController();

  Widget subject_widget() {
    return TextField(
      controller: passCodeController,
      decoration: InputDecoration(
        hintText: 'TG Pass Code*',
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: RSColor.primary), // Border color
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: RSColor.primary,
            width: 2,
          ), // Focused border color
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: RSColor.medieum,
          ), // Default border color
        ),
        prefixIcon: Icon(Icons.subject, color: RSColor.medieum),
      ),
      cursorColor: RSColor.medieum,
      maxLength: 100,
    );
  }

  Widget submit_button() {
    return ElevatedButton(
      onPressed: () async {
        var token = await prefHandler.getUserToken();
        RSRepo().checkTGCode(
          reqData: {
            "PR_TOKEN": token,
            "PR_KEY": passCodeController.text.trim(),
          },
          onSuccess: (data) {
            if (data.isSuccess) {
              passCodeController.text = "";
              final tgUrl = (vcbTechModel.value?.prTgUrl ?? "").trim();
              if (tgUrl.isNotEmpty) {
                Get.back();
                Get.to(
                      () => PdfViewPage(
                    url: tgUrl,
                    title: cbtCommonModel?.prName ?? "TG",
                  ),
                );
              } else {
                Get.back();
                RSLTSAM.showSnack(
                  message: "TG Data Not Available",
                  contentType: ContentType.failure,
                );
              }
            } else {
              RSLTSAM.showSnack(
                message: data.errorCause,
                contentType: ContentType.failure,
              );
            }
          },
          onError: (e) {},
          beforeSend: () {},
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: RSColor.medieum,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: RSText(
        'SUBMIT',
        style: TStyle.f14_B.styleWith(fontWeight: FontWeight.w800),
      ),
    );
  }

  CachedVideoPlayerPlus? player;
  bool isPlay = false;
  double volume = 1;

  VideoPlayerController get vcController => player!.controller;

  void seekBy(Duration offset) {
    vcController.seekTo(vcController.value.position + offset);
  }

  void initVideo({String url = "", int id = 0}) {
    isLoaderVideo.value = true;
    if (player != null) {
      player!.dispose();
    }
    player = CachedVideoPlayerPlus.networkUrl(
      Uri.parse(url),

      // Uri.parse("https://vinitagsnpkumari.s3.cyfuture.cloud/media/v5/module-1-1-20-10-min.mp4?token=8bfb8536b324fd6fa9cc956b800c70a8"),
      invalidateCacheIfOlderThan: const Duration(minutes: 500),
    );

    player!.initialize().then((value) async {
      // await _player.controller.setLooping(true);
      // player.controller.seekTo(
      //   Duration(seconds: widget.resObject!.prCompletedDuration!),
      // );
      player!.controller.play();
      saveTrackerAPI(0, id);
      isLoaderVideo.value = false;
      isPlay = true;
      // if (mounted) setState(() {});
      // repeatCounter();
    });
  }

  repeatCounter() {
    // Future.delayed(Duration(seconds: 1),(){
    //   widget.resObject!.prCompletedDuration=_controller.value.position.inSeconds;
    //   count++;
    //   setState(() {
    //   });
    //   repeatCounter();
    // });

    // viewDur = Timer.periodic(const Duration(seconds: 1), (timer) {
    //   // widget.resObject!.prCompletedDuration = count;
    //   if (count % 15 == 0) {
    //     // saveTrackerAPI(widget.resObject!.prCompletedDuration, widget.resObject!.prId);
    //     saveTrackerAPI(
    //       _controller.value.position.inSeconds,
    //       widget.resObject!.prId,
    //     );
    //   }
    //   setState(() {});
    //   count++;
    // });
  }

  void saveTrackerAPI(int? prCompletedDuration, int? prId) async {
    // isClickItem.value = true;
    // reqData.addIf(true, "PR_TOKEN", token);
    // var token = await prefHandler.getLoginToken();

    var token = await prefHandler.getLoginToken();

    print("TG TOKEN => $token");

    await RSRepo().addActivity(
      type: "video",
      id: prId.toString(),
      onSuccess: (posts) async {},
      onError: (error) {},
      beforeSend: () {},
    );
  }
}

class EBookModel {
  String? title;
  List<PrFlashCardDatum>? bookPageImg;

  EBookModel({this.title, this.bookPageImg});
}

class Book {
  final String imagePath;
  final String title;
  final String subtitle;

  Book(this.imagePath, this.title, this.subtitle);
}
