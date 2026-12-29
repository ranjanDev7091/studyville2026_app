
import 'package:get/get.dart';
import '../../db/cache/preference_handler.dart';
import '../../rs_controller/rs_controller.dart';
import '../../rs_repo/rs_repo_list.dart';
import 'classes_model.dart';

class ClassController extends RsController {
  RxList<ClassDataModel> classessList = <ClassDataModel>[].obs;
  RxBool isLoading = true.obs;

  @override
  void onReady() async {
    super.onReady();
  }

  Future<void> loadClassList({int category_id = 0}) async {
    isLoading.value = true;
    var token = await prefHandler.getUserToken();
    var category_idStr=await prefHandler.getCategoryId();
    classessList.clear();
    RSRepo().getClassList(
      reqData: {"PR_CATEGORY_ID": category_idStr, "PR_TOKEN": token},
      onSuccess: (posts) {
        if (posts.isSuccess) {
          classessList.addAll(posts.resObject!);
        } else {
          classessList.value = [];
        }

        isLoading.value = false;
      },
      onError: (error) {
        isLoading.value = false;
        print("Error");
      },
      beforeSend: () {},
    );
  }

  void onUpdateListClick(int index, {required bool isView}) async {
    prefHandler.setClassId(classessList[index].prClassId.toString());
    prefHandler.setClassName(classessList[index].prName!);
    if (index != 10000) {
      Get.back(result: "SELECTED");
    } else {
      Get.back();
    }
  }
}
