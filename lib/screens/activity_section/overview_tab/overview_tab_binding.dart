import 'package:get/get.dart';
import 'overview_tab_controller.dart';

class OverviewTabBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<OverviewTabController>(() => OverviewTabController());
  }

}