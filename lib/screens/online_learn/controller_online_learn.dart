
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../db/cache/preference_handler.dart';
import '../../model/rs_books_model.dart';
import '../../rs_controller/rs_controller.dart';
import '../../rs_repo/rs_repo_list.dart';
import '../classes/classes_controller.dart';
import '../rc_book_click_master/books_click_event_binding.dart';
import '../rc_book_click_master/books_click_event_view.dart';
import '../rs_category/rs_category_controller.dart';

class LearnController extends RsController {

  final RxList<String?> bannerList = <String>[].obs;

  RxString categoryID = "".obs;
  RxBool isTv = false.obs;
  RxString classID = "".obs;
  RxString categoryName = "".obs;
  RxString className = "".obs;

  final RxList<BooksData?> booksList = <BooksData>[].obs;

  late BuildContext _context;

  final RxBool isLoading = true.obs;

  @override
  void onReady() async {
    Get.put(CategoryController());
    Get.put(ClassController());
  }

  void openMenu(BooksData booksData) async {
    Get.to(() => BookClickEvent(booksData), binding: BookClickEventBinding());
  }

  Future<void> loadSubject({bool isGoBack = false}) async {
    isLoading.value = true;
    var classId = await prefHandler.getClassId();
    var categoryId = await prefHandler.getCategoryId();
    var token = await prefHandler.getUserToken();
    RSRepo().getBooksData(
      reqData: {
        'PR_CLASS_ID': classId,
        "PR_CATEGORY_ID": categoryId,
        "PR_TOKEN": token
      },
      onSuccess: (posts) {
        if (posts.isSuccess) {
          booksList.value.clear();
          booksList.value.clear();
          booksList.value = posts.resObject!;
          booksList.value = posts.resObject!;
        } else {
          booksList.value = [];
          booksList.value = [];
        }

        if (isGoBack) {
          Get.back();
        }
        isLoading.value = false;
        update();
      },
      onError: (error) {
        booksList.value.clear();
        booksList.value.clear();
        isLoading.value = false;
      },
      beforeSend: () {},
    );
    isLoading.value = false;
  }

  Future<void> setUserDetails() async {
    categoryID.value = (await prefHandler.getCategoryId())!;
    categoryName.value = (await prefHandler.getCategoryName())!;
    className.value = (await prefHandler.getClassName())!;
    classID.value = (await prefHandler.getClassId())!;

    await loadSubject();
  }

  @override
  void onInit() {
    setUserDetails();
    super.onInit();
  }

  // static final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();

  void getDeviceInfo() async {
    // AndroidDeviceInfo androidInfo = await deviceInfoPlugin.androidInfo;
    isTv.value = MediaQuery.of(Get.context!).size.width > 700;
    // androidInfo.systemFeatures.contains('android.software.leanback');
  }
}
