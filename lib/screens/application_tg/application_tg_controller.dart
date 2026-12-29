import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../db/cache/preference_handler.dart';
import '../../model/application_tg_model.dart';
import '../../model/category_model.dart';
import '../../model/rs_books_model.dart';
import '../../model/vcb_tech_model.dart';
import '../../rs_repo/rs_repo_list.dart';
import '../../screens/classes/classes_model.dart';
import '../rc_book_click_master/books_click_event_binding.dart';
import '../rc_book_click_master/books_click_event_controller.dart';
import '../rc_book_click_master/books_click_event_view.dart';
import 'application_tg_activity.dart';
import 'dart:io';
import 'package:archive/archive.dart';

class ApplicationTgController extends GetxController {
  TextEditingController searchController = TextEditingController();

  RxBool isLoading = false.obs;

  RxDouble downloadProgress = 0.0.obs;

  RxBool isDownloading = false.obs;

  RxString downloadingBook = "".obs;

  RxList<CategoryModel> categoryList = <CategoryModel>[].obs;

  RxList<CategoryModel> filteredCategory = <CategoryModel>[].obs;

  RxList<ApplicationTg> allBooks = <ApplicationTg>[].obs;

  RxList<ClassDataModel> classList = <ClassDataModel>[].obs;

  RxList<ApplicationTg> bookList = <ApplicationTg>[].obs;

  RxList<ApplicationTg> filtered = <ApplicationTg>[].obs;

  RxnInt selectedCategoryId = RxnInt();

  RxnInt selectedClassId = RxnInt();

  RxInt selectedTab = 0.obs;

  @override
  void onInit() {
    super.onInit();

    loadCategories();
  }

  Future<void> loadCategories() async {
    try {
      isLoading.value = true;

      String? token = await prefHandler.getUserToken();

      RSRepo().getCategoryList(
        reqData: {"PR_TOKEN": token},

        beforeSend: () {},

        onSuccess: (res) {
          print("CATEGORY API => ${res.resObject}");

          categoryList.clear();

          filteredCategory.clear();

          if (res.isSuccess && res.resObject != null) {
            categoryList.assignAll(res.resObject!);

            filteredCategory.assignAll(categoryList);
          }

          isLoading.value = false;
        },

        onError: (e) {
          isLoading.value = false;

          print("CATEGORY ERROR => $e");
        },
      );
    } catch (e) {
      isLoading.value = false;

      print("CATEGORY EXCEPTION => $e");
    }
  }

  Future<void> loadClasses() async {
    try {
      String? token = await prefHandler.getUserToken();

      RSRepo().getClassList(
        reqData: {
          "PR_CATEGORY_ID": selectedCategoryId.value.toString(),

          "PR_TOKEN": token,
        },

        beforeSend: () {},

        onSuccess: (res) async {
          print("CLASS API => ${res.resObject}");

          classList.clear();

          if (res.isSuccess && res.resObject != null) {
            classList.assignAll(res.resObject!);

            // =====================================
            // DEFAULT FIRST CLASS
            // =====================================

            // if (classList.isNotEmpty) {
            //
            //   selectedClassId.value =
            //       classList.first.prClassId;
            // }

            if (classList.isNotEmpty) {
              selectedClassId.value = classList.first.prClassId;

              await loadBooks();
            }
          }
        },

        onError: (e) {
          print("CLASS ERROR => $e");
        },
      );
    } catch (e) {
      print("CLASS EXCEPTION => $e");
    }
  }

  Future<void> loadBooks() async {
    try {
      isLoading.value = true;

      String? token = await prefHandler.getUserToken();

      bookList.clear();

      filtered.clear();

      RSRepo().getBooksData(
        reqData: {
          "PR_CATEGORY_ID": selectedCategoryId.value.toString(),

          "PR_CLASS_ID": selectedClassId.value.toString(),

          "PR_TOKEN": token,
        },

        beforeSend: () {},

        onSuccess: (res) {
          print("BOOK API => ${res.resObject}");

          if (res.isSuccess && res.resObject != null) {
            List<BooksData> books = res.resObject!;
            for (var e in books) {
              final appBook = ApplicationTg(
                prId: e.prID,

                prName: e.prName ?? "",

                prIcon: (e.prThumbURL != null && e.prThumbURL!.isNotEmpty)
                    ? e.prThumbURL
                    : (e.prURL ?? ""),

                prPackageUrl: e.prURL ?? "",

                prOfflinePackage: "",

                prCategory: null,

                prClass: null,

                prSubject: null,

                // ==================================
                // DEFAULT FALSE
                // ==================================
                hasAnimation: false,

                hasFlipbook: false,

                hasTg: false,
              );

              bookList.add(appBook);

              // ======================================
              // CHECK BOOK CONTENT API
              // ======================================

              RSRepo().getBookContentData(
                reqData: {"PR_BOOK_ID": e.prID.toString(), "PR_TOKEN": token},

                beforeSend: () {},

                onSuccess: (data) {
                  // ================================
                  // ANIMATION
                  // ================================

                  appBook.hasAnimation =
                      data.prVideoData != null && data.prVideoData!.isNotEmpty;

                  // ================================
                  // FLIPBOOK
                  // ================================

                  appBook.hasFlipbook = (data.prEbookUrl ?? "").isNotEmpty;

                  // ================================
                  // TG
                  // ================================

                  appBook.hasTg = (data.prTgUrl ?? "").isNotEmpty;

                  // ================================
                  // REFRESH
                  // ================================

                  bookList.refresh();

                  filtered.refresh();
                },

                onError: (e) {
                  print("CONTENT CHECK ERROR => $e");
                },
              );
            }

            filtered.assignAll(bookList);
          }

          isLoading.value = false;
        },

        onError: (e) {
          isLoading.value = false;

          print("BOOK ERROR => $e");
        },
      );
    } catch (e) {
      isLoading.value = false;

      print("BOOK EXCEPTION => $e");
    }
  }

  Future<void> onCategorySelected(int? id) async {
    selectedCategoryId.value = id;

    selectedClassId.value = null;

    classList.clear();

    bookList.clear();

    filtered.clear();

    // await loadClasses();
    //

    // await loadBooks();

    await loadClasses();
  }

  Future<void> onClassSelected(int? id) async {
    selectedClassId.value = id;

    await loadBooks();
  }

  void onCategorySearch(String value) {
    if (value.isEmpty) {
      filteredCategory.assignAll(categoryList);

      return;
    }

    filteredCategory.assignAll(
      categoryList.where((e) {
        return (e.prName ?? "").toLowerCase().contains(value.toLowerCase());
      }).toList(),
    );
  }

  // ==========================================================
  // BOOK SEARCH
  // ==========================================================

  void onSearchChanged(String value) {
    if (value.isEmpty) {
      filtered.assignAll(bookList);

      return;
    }

    filtered.assignAll(
      bookList.where((e) {
        return (e.prName ?? "").toLowerCase().contains(value.toLowerCase());
      }).toList(),
    );
  }

  void onTabChange(int index) {
    selectedTab.value = index;

    loadBooks();
  }

  void onUpdateListClick(int index, {bool isView = false}) async {
    final item = filtered[index];

    print("BOOK URL => ${item.prPackageUrl}");

    // ======================================================
    // VIEW / WATCH / TG
    // ======================================================

    if (isView) {
      try {
        String? token = await prefHandler.getUserToken();

        isLoading.value = true;

        RSRepo().getBookContentData(
          reqData: {"PR_BOOK_ID": item.prId.toString(), "PR_TOKEN": token},

          beforeSend: () {},

          onSuccess: (data) async {
            isLoading.value = false;

            String openUrl = "";

            // ======================================
            // ANIMATION
            // ======================================

            if (selectedTab.value == 0) {
              if (data.prVideoData != null && data.prVideoData!.isNotEmpty) {
                openUrl = data.prVideoData!.first.prVideoUrl ?? "";
              }
            } else if (selectedTab.value == 1) {
              openUrl = data.prEbookUrl ?? "";
            } else {
              openUrl = data.prTgUrl ?? "";
            }

            if (openUrl.isEmpty) {
              Get.snackbar("Soon", "Content not available");

              return;
            }

            // ======================================
            // VIDEO
            // ======================================

            if (selectedTab.value == 0) {
              if (data.prVideoData != null && data.prVideoData!.isNotEmpty) {
                final videos = data.prVideoData!
                    .map(
                      (e) => {
                        "title": e.prTitle ?? "",
                        "video": e.prVideoUrl ?? "",
                        "thumb": item.prIcon ?? "",
                        "id": e.prID ?? 0,
                      },
                    )
                    .toList();

                if (Get.isRegistered<BookClickEventController>()) {
                  Get.delete<BookClickEventController>(force: true);
                }

                Get.put(BookClickEventController());

                await Get.to(
                  () =>
                      VideoPlayerView(title: item.prName ?? "", videos: videos),
                  preventDuplicates: false,
                );

                if (Get.isRegistered<BookClickEventController>()) {
                  Get.delete<BookClickEventController>(force: true);
                }
              } else {
                Get.snackbar("Soon", "Video not available");
              }
            }
            // ======================================
            // FLIPBOOK
            // ======================================
            else if (selectedTab.value == 1) {
              if ((data.prEbookUrl ?? "").isNotEmpty) {
                Get.to(
                  () => PdfViewPage(
                    url: data.prEbookUrl ?? "",

                    title: item.prName ?? "",
                  ),
                );
              } else {
                Get.snackbar("Soon", "Flipbook not available");
              }
            } else {
              if ((data.prTgUrl ?? "").isEmpty) {
                Get.snackbar("Soon", "TG not available");

                return;
              }

              // Get.to(
              //   () => Scaffold(
              //     appBar: AppBar(title: Text(item.prName ?? "")),
              //
              //     body: InAppWebView(
              //       initialUrlRequest: URLRequest(url: WebUri(data.prTgUrl!)),
              //     ),
              //   ),
              // );

              Get.to(
                    () => PdfViewPage(
                  url: data.prTgUrl!,
                  title: item.prName ?? "",
                ),
              );

            }
          },

          onError: (e) {
            isLoading.value = false;

            print("BOOK CONTENT ERROR => $e");

            Get.snackbar("Error", e.toString());
          },
        );
      } catch (e) {
        isLoading.value = false;

        print(e);

        Get.snackbar("Error", e.toString());
      }

      return;
    }

    try {
      if (!kIsWeb) {

        PermissionStatus status =
        await Permission.manageExternalStorage.request();

        if (!status.isGranted) {

          Get.snackbar(
            "Permission Required",
            "Storage permission is required to download files",
          );

          return;
        }
      }

      Directory dir = Directory("/storage/emulated/0/a");

      if (!await dir.exists()) {
        dir.createSync(recursive: true);
      }

      String safeName = (item.prName ?? "book")
          .replaceAll("/", "_")
          .replaceAll(":", "_");

      // String extension =
      //
      // selectedTab.value == 0
      //
      //     ? ".mp4"
      //
      //     : ".pdf";

      String extension;

      if (selectedTab.value == 0) {
        extension = ".mp4";
      } else if (selectedTab.value == 1) {
        extension = ".pdf";
      } else {
        extension = ".zip";
      }

      String filePath = "${dir.path}/$safeName$extension";

      String? token = await prefHandler.getUserToken();

      RSRepo().getBookContentData(
        reqData: {"PR_BOOK_ID": item.prId.toString(), "PR_TOKEN": token},

        beforeSend: () {},

        onSuccess: (data) async {
          String downloadUrl = "";

          if (selectedTab.value == 0) {
            if (data.prVideoData != null && data.prVideoData!.isNotEmpty) {
              downloadUrl = data.prVideoData!.first.prVideoUrl ?? "";
            }
          } else if (selectedTab.value == 1) {
            downloadUrl = data.prEbookUrl ?? "";
          } else {
            downloadUrl = data.prTgPackage ?? "";
          }

          if (downloadUrl.isEmpty) {
            Get.snackbar("Soon", "Download not available");

            return;
          }

          // ======================================
          // DOWNLOAD DIALOG
          // ======================================

          RxDouble progressValue = 0.0.obs;

          Get.dialog(
            StatefulBuilder(
              builder: (context, setState) {
                return Dialog(
                  backgroundColor: Colors.transparent,

                  elevation: 0,

                  child: Container(
                    padding: const EdgeInsets.all(22),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(28),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(.12),

                          blurRadius: 25,

                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),

                    child: Column(
                      mainAxisSize: MainAxisSize.min,

                      children: [
                        // ==================================
                        // ICON
                        // ==================================
                        Container(
                          height: 80,
                          width: 80,

                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.green.shade400,

                                Colors.green.shade700,
                              ],
                            ),

                            shape: BoxShape.circle,
                          ),

                          child: const Icon(
                            Icons.download_rounded,

                            color: Colors.white,

                            size: 42,
                          ),
                        ),

                        const SizedBox(height: 22),

                        // ==================================
                        // TITLE
                        // ==================================
                        Text(
                          item.prName ?? "",

                          maxLines: 2,

                          overflow: TextOverflow.ellipsis,

                          textAlign: TextAlign.center,

                          style: const TextStyle(
                            fontSize: 16,

                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 25),

                        // ==================================
                        // PROGRESS BAR
                        // ==================================
                        ClipRRect(
                          borderRadius: BorderRadius.circular(30),

                          child: Stack(
                            children: [
                              // BACKGROUND
                              Container(
                                height: 26,

                                width: double.infinity,

                                color: Colors.grey.shade200,
                              ),

                              // GREEN PROGRESS
                              Obx(
                                () => FractionallySizedBox(
                                  alignment: Alignment.centerLeft,

                                  widthFactor: progressValue.value,

                                  child: Container(
                                    height: 26,

                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.green.shade400,

                                          Colors.green.shade700,
                                        ],
                                      ),

                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                  ),
                                ),
                              ),

                              // PERCENT
                              Positioned.fill(
                                child: Center(
                                  child: Obx(
                                    () => Text(
                                      "${(progressValue.value * 100).toInt()}%",

                                      style: const TextStyle(
                                        color: Colors.black87,

                                        fontWeight: FontWeight.w800,

                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 18),

                        Text(
                          "Downloading file...",

                          style: TextStyle(
                            color: Colors.grey.shade700,

                            fontSize: 14,

                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            barrierDismissible: false,
          );

          // await Dio().download(
          //
          // downloadUrl,
          //
          // filePath,
          //
          // onReceiveProgress:
          // (received, total) {
          //
          //   if(total != -1){
          //
          //     progressValue.value =
          //         received / total;
          //   }
          // },
          // );
          // progressValue.value = 1.0;
          //
          // await Future.delayed(
          //   const Duration(milliseconds: 300),
          // );

          //
          // Get.back();
          //
          // Get.snackbar(
          //
          // "Downloaded ✅",
          //
          // "Saved in phone storage",
          //
          // backgroundColor:
          // Colors.green,
          //
          // colorText:
          // Colors.white,
          //
          // snackPosition:
          // SnackPosition.BOTTOM,
          // );

          await Dio().download(
            downloadUrl,

            filePath,

            onReceiveProgress: (received, total) {
              if (total != -1) {
                progressValue.value = received / total;
              }
            },
          );

          // Force 100%

          progressValue.value = 1.0;

          // UI ko update hone do

          await Future.delayed(const Duration(seconds: 1));

          Get.back();

          await Future.delayed(const Duration(milliseconds: 200));

          Get.snackbar(
            "Downloaded ✅",

            item.prName ?? "",

            backgroundColor: Colors.green,

            colorText: Colors.white,
          );
        },

        onError: (e) {
          Get.snackbar("Error", e.toString());
        },
      );
    } catch (e) {
      print("DOWNLOAD ERROR => $e");

      Get.snackbar("Error", e.toString());
    }
  }

  @override
  void onClose() {
    searchController.dispose();

    super.onClose();
  }
}
