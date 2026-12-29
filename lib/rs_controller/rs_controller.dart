import 'package:get/get.dart';

import '../rs_enum/rs_enum.dart';

class RsController extends GetxController{

  RxBool changeState = true.obs;
  Rx<RSstate> rsState = RSstate.LOADING.obs;
  changeStatus() {
    if(changeState.value){
      changeState.value = false;
    }
    else {
      changeState.value = true;
    }
    update();
  }

}