import 'package:studyville/rs_controller/rs_controller.dart';
import 'package:studyville/rs_repo/rs_repo_list.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../db/cache/preference_handler.dart';
import '../../model/category_model.dart';

class CategoryController extends RsController {
  TextEditingController searchController = TextEditingController();
  final RxBool isLoading = true.obs;
  final RxBool isBtnLoading = false.obs;
  final RxBool isAdd = false.obs;
  final RxBool isView = true.obs;
  final RxBool isDelete = false.obs;
  final RxInt isSelectedPosition = 10000.obs;
  final RxInt currentPage = 1.obs;
  RxList<CategoryModel> categoryList = <CategoryModel>[].obs;

  @override
  void onReady() async {

    super.onReady();
  }

  Future<void> loadCategory({bool isGoBack = false}) async {
    isLoading.value = true;
    var token = await prefHandler.getUserToken();
    RSRepo().getCategoryList(
      reqData: {"PR_TOKEN":token},
      // reqData: {"PR_APP_KEY": "studyville"},
      onSuccess: (posts) {
        if (posts.isSuccess) {
          categoryList.clear();
          categoryList.addAll(posts.resObject!);
          categoryList.addAll(posts.resObject!);
        } else {
          categoryList.value = [];
        }

        isLoading.value = false;
      },
      onError: (error) {
        isLoading.value = false;
        print("Error");
      },
      beforeSend: () {},
    );
    isLoading.value = false;
  }


  //
  // void onUpdateListClick(
  //   int index, {
  //   required bool isView,
  //   required bool isDelete,
  // }) async {
  //   isAdd.value = true;
  //   this.isView.value = isView;
  //   this.isDelete.value = isDelete;
  //
  //   await prefHandler.setCategoryId(
  //     categoryList[index].prCategoryId.toString(),
  //   );
  //   await prefHandler.setCategoryName(categoryList[index].prName!);
  //
  //   Get.to(const ClassesView())?.then(
  //     (value) => {
  //       if (value == "SELECTED") {Get.back()},
  //     },
  //   );
  // }

}
