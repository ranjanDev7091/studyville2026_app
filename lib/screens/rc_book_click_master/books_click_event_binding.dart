import 'package:studyville/screens/rc_book_click_master/books_click_event_controller.dart';
import 'package:get/get.dart';
import '../scanned_data/scanned_controller.dart';

class BookClickEventBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BookClickEventController>(() => BookClickEventController());
    Get.lazyPut<ScannedController>(() => ScannedController());
  }
}
