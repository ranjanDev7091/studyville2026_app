import 'package:get/get.dart';

import 'letter_id_controller.dart';

class LetterIdBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<LetterIdController>(() => LetterIdController());
  }

}