import 'package:get/get.dart';

import '../online_live_exam/live_exam_model.dart';

class ResultController extends GetxController {
  RxInt paperID = 0.obs;
  RxBool isLoading = true.obs;
  Rx<ResultDataWithPaperModel>? analysReport = ResultDataWithPaperModel().obs;

  void setPaperId(ResultDataWithPaperModel resultDataWithPaperModel) async {
    isLoading.value = true;
    analysReport!.value = resultDataWithPaperModel;
    isLoading.value = false;
    // await examResult();
  }
}
