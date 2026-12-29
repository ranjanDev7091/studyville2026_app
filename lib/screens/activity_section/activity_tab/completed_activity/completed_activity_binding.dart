import 'package:get/get.dart';

import 'completed_activity_controller.dart';

class CompletedActivityBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CompletedActivityController>(
          () => CompletedActivityController(),
    );
  }
}