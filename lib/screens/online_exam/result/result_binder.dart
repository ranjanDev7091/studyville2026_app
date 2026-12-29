import 'package:studyville/screens/online_exam/result/result_view_controller.dart';
import 'package:get/get.dart';

class ResultViewBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ResultController>(
          () => ResultController(),
    );
  }
}