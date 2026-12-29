import 'package:get/get.dart';

import 'live_exam_controller.dart';

class LiveExamBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LiveExamController>(
          () => LiveExamController(),
    );
  }
}