import 'package:studyville/screens/verification/scanunsuccessful/scanfailcontroller.dart';
import 'package:get/get.dart';
class ScanfailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ScanfailController>(
          () => ScanfailController(),
    );
  }
}