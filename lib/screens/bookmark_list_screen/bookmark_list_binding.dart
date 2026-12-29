import 'package:get/get.dart';
import 'bookmark_list_controller.dart';

class ReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BookmarkListController>(
          () => BookmarkListController(),
    );
  }
}