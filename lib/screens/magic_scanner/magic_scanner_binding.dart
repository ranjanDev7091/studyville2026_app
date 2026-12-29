import 'package:get/get.dart';
import 'magic_scanner_controller.dart';

class MagicScannerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MagicScannerController>(
          () => MagicScannerController(),
    );
  }
}