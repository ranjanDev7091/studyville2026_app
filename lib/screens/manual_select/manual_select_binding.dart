import 'package:get/get.dart';

import 'manual_select_controller.dart';

class ManualSelectBinding  extends Bindings{
  @override
  void dependencies() {
   Get.lazyPut<ManualSelectController>(() =>ManualSelectController());
  }

}