import 'package:get/get.dart';

import 'ai_advisor_controller.dart';

class AiAdvisorBinding extends Bindings {
  @override
  void dependencies() {
    final args = Get.arguments as Map<String, dynamic>? ?? {};
    Get.lazyPut<AiAdvisorController>(
          () => AiAdvisorController(
        bookId: (args["bookId"] ?? "").toString(),
        bookName: (args["bookName"] ?? "").toString(),
      ),
    );
  }
}
