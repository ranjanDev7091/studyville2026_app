
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../db/cache/preference_handler.dart';
import '../../model/category_model.dart';
import '../../model/rs_books_model.dart';
import '../../rs_repo/rs_repo_list.dart';
import '../classes/classes_model.dart';

class ManualSelectController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final searchController = TextEditingController();

  RxBool isLoading = false.obs;
  RxBool isClassLoading = false.obs;
  RxBool isBookLoading = false.obs;

  RxList<CategoryModel> seriesList = <CategoryModel>[].obs;
  RxList<CategoryModel> filteredList = <CategoryModel>[].obs;

  RxList<ClassDataModel> classList = <ClassDataModel>[].obs;
  RxList<BooksData> booksList = <BooksData>[].obs;

  Rxn<CategoryModel> selectedSeries = Rxn<CategoryModel>();
  Rxn<ClassDataModel> selectedClass = Rxn<ClassDataModel>();

  late AnimationController animationController;
  late Animation<double> animation;

  @override
  void onInit() {
    super.onInit();

    searchController.addListener(filterData);

    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    animation = Tween<double>(begin: -10, end: 10).animate(
      CurvedAnimation(
        parent: animationController,
        curve: Curves.easeInOut,
      ),
    );

    animationController.repeat(reverse: true);

    loadSeries();
  }

  Future<void> loadSeries() async {
    isLoading.value = true;

    final token = await prefHandler.getUserToken();

    RSRepo().getCategoryList(
      reqData: {
        "PR_TOKEN": token,
      },
      beforeSend: () {},
      onSuccess: (res) {
        isLoading.value = false;

        if (res.isSuccess && res.resObject != null) {
          seriesList.assignAll(res.resObject!);
          filteredList.assignAll(res.resObject!);
        } else {
          seriesList.clear();
          filteredList.clear();
        }
      },
      onError: (e) {
        isLoading.value = false;
        seriesList.clear();
        filteredList.clear();
      },
    );
  }

  void filterData() {
    final value = searchController.text.trim().toLowerCase();

    if (value.isEmpty) {
      filteredList.assignAll(seriesList);
      return;
    }

    filteredList.assignAll(
      seriesList.where(
            (e) => (e.prName ?? "").toLowerCase().contains(value),
      ),
    );
  }

  Future<void> selectSeries(CategoryModel item) async {
    selectedSeries.value = item;
    selectedClass.value = null;

    classList.clear();
    booksList.clear();

    isClassLoading.value = true;

    final token = await prefHandler.getUserToken();

    RSRepo().getClassList(
      reqData: {
        "PR_TOKEN": token,
        "PR_CATEGORY_ID": "${item.prCategoryId ?? ""}",
      },
      beforeSend: () {},
      onSuccess: (res) {
        isClassLoading.value = false;

        if (res.isSuccess && res.resObject != null) {
          classList.assignAll(res.resObject!);
        } else {
          classList.clear();
        }
      },
      onError: (e) {
        isClassLoading.value = false;
        classList.clear();
      },
    );
  }

  Future<void> selectClass(ClassDataModel item) async {
    selectedClass.value = item;

    booksList.clear();
    isBookLoading.value = true;

    final token = await prefHandler.getUserToken();

    RSRepo().getBooksData(
      reqData: {
        "PR_TOKEN": token,
        "PR_CATEGORY_ID": "${selectedSeries.value?.prCategoryId ?? ""}",
        "PR_CLASS_ID": "${item.prClassId ?? ""}",
      },
      beforeSend: () {},
      onSuccess: (res) {
        isBookLoading.value = false;

        if (res.isSuccess && res.resObject != null) {
          booksList.assignAll(res.resObject!);
        } else {
          booksList.clear();
        }
      },
      onError: (e) {
        isBookLoading.value = false;
        booksList.clear();
      },
    );
  }

  

  @override
  void onClose() {
    searchController.dispose();
    animationController.dispose();
    super.onClose();
  }
}