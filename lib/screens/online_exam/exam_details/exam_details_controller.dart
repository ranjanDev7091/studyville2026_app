import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../db/cache/preference_handler.dart';
import '../../../utils/rs_l_t_s_am.dart';
import '../exam_details_model.dart';
import '../model_exam.dart';
import '../online_live_exam/live_exam_view.dart';
import '../repo_exam.dart';

class ExamDetailsController extends GetxController {
  RxString categoryID = "".obs;
  RxString classID = "".obs;
  RxString categoryName = "".obs;
  RxString className = "".obs;
  final RxString sharedValue = "Analysis".obs;
  late ExamQuestionList item;


  final Rx<ExamQuestionDetails> examQuestionDetails = ExamQuestionDetails().obs;

  late BuildContext _context;

  final RxBool isLoading = true.obs;

  @override
  void onReady() async {
    // Get.put(DepartmentLFController());
    // Get.put(CategoryController());
  }


  onUpdateValue(String value) {
    sharedValue.value = value;
  }

  Future<void> loadExamQuestion(ExamQuestionList item, bool isSolution) async {
    this.item = item;
    isLoading.value = true;
    var token = await prefHandler.getUserToken();
    var categoryId = await prefHandler.getCategoryId();
    ExamProvider().getExamQuestionListDet(
      data: {"PR_TOKEN": token, "PR_TEST_PAPER_ID": item.prTestPaperId},
      urlStr: isSolution
          ? "mobile-api/test-paper-solution"
          : "mobile-api/online-test-paper",
      codeType: "",
      onSuccess: (posts) {
        if (posts.isSuccess) {
          examQuestionDetails.value = posts.resObject!;
        } else {}
        isLoading.value = false;
        update();
      },
      onError: (error) {
        isLoading.value = true;
      },
      beforeSend: () {},
    );
    // isLoading.value = false;
  }

  Future<void> setUserDetails() async {
    categoryID.value = (await prefHandler.getCategoryId())!;
    categoryName.value = (await prefHandler.getCategoryName())!;
    className.value = (await prefHandler.getClassName())!;
    classID.value = (await prefHandler.getClassId())!;
    // await loadSubject();
    // await loadExamQuestion();
  }

  @override
  void onInit() {
    setUserDetails();
    super.onInit();
  }

  Future<void> startExam(bool isSolution) async {
    if (examQuestionDetails.value.prQuestions!.isNotEmpty) {
      Get.to(LiveExamView(
          examQuestionDetails: examQuestionDetails.value,
          isSolution: isSolution));
    } else {
      RSLTSAM.showSnack(message: "Please wait for upload questions from admin ");
    }
  }


}
