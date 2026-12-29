import 'package:studyville/screens/verification/verificationcontroller.dart';
import 'package:get/get.dart';

class VerificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<VerificationController>(
          () => VerificationController(),
    );
  }
}