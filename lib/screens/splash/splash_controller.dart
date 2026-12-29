// import 'package:studyville/screens/scanned_data/scanned_controller.dart';
// import 'package:studyville/utils/rs_s_s.dart';
// import 'package:get/get.dart';
//
// import '../../app_route/app_pages.dart';
// import '../../db/cache/preference_handler.dart';
// import '../bookmark_list_screen/bookmark_list_controller.dart';
// import '../rc_book_click_master/books_click_event_controller.dart';
// import '../rc_book_click_master/books_click_event_view.dart';
//
// class SplashController extends GetxController {
//   final RxBool isLoading = true.obs;
//   RxBool isScanned = false.obs;
//
//   @override
//   void onReady() async {
//     navigateToView();
//     super.onReady();
//   }
//
//   Future<void> navigateToView() async {
//     Future.delayed(const Duration(seconds: 2), () async {
//       if (await prefHandler.isLogIn()) {
//
//         if(ReoSparkSize.getWeb()){
//           Get.toNamed(Routes.HOME);
//         }else{
//           Get.toNamed(Routes.START);
//         }
//
//       } else {
//         Get.toNamed(Routes.LOGIN);
//       }
//     });
//   }
// }


import 'package:studyville/screens/scanned_data/scanned_controller.dart';
import 'package:studyville/utils/rs_s_s.dart';
import 'package:get/get.dart';

import '../../app_route/app_pages.dart';
import '../../db/cache/preference_handler.dart';
import '../bookmark_list_screen/bookmark_list_controller.dart';
import '../rc_book_click_master/books_click_event_controller.dart';
import '../rc_book_click_master/books_click_event_view.dart';

class SplashController extends GetxController {
  final RxBool isLoading = true.obs;
  RxBool isScanned = false.obs;

  @override
  void onReady() async {
    navigateToView();
    super.onReady();
  }

  Future<void> navigateToView() async {
    Future.delayed(const Duration(seconds: 2), () async {
      if (await prefHandler.isLogIn()) {

        if(ReoSparkSize.getWeb()){
          Get.offAllNamed(Routes.HOME);
        }else{
          Get.offAllNamed(Routes.START);
        }

      } else {
        Get.offAllNamed(Routes.LOGIN);
      }
    });
  }
}