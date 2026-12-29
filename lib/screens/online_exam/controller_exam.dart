import 'package:studyville/screens/online_exam/repo_exam.dart';
import 'package:studyville/screens/online_exam/result/analysis_model.dart';
import 'package:get/get.dart';

import '../../db/cache/preference_handler.dart';
import 'model_exam.dart';

class ExamController extends GetxController {

  final RxList<String?> bannerList = <String>[].obs;

  RxString categoryID = "".obs;
  RxString classID = "".obs;
  RxString typeTab = "UNATTEMPTED".obs;
  RxString categoryName = "".obs;
  RxString className = "".obs;
  final RxString sharedValue = "Analysis".obs;
  Rx<AnalysisReport>? analysReport = AnalysisReport().obs;

  final RxList<ExamQuestionList> examList = <ExamQuestionList>[].obs;
  final RxBool isLoading = true.obs;

  @override
  void onReady() async {
    // Get.put(DepartmentLFController());
    // Get.put(CategoryController());
  }


  onUpdateValue(String value) {
    sharedValue.value = value;

    if ("Analysis" == value) {
    } else {
      if ("Unattempted" == value) {
        typeTab.value = "UNATTEMPTED";
      } else if ("Attempted" == value) {
        typeTab.value = "ATTEMPTED";
      } else if ("Recommended" == value) {
        typeTab.value = "RECOMMENDED";
      }
    }
    loadExamQuestion();
  }

  Future<void> loadExamQuestion() async {
    isLoading.value = true;
    var token = await prefHandler.getUserToken();
    ExamProvider().getExamQuestionList(
      data: {"PR_TOKEN": token, "PR_TYPE": typeTab.value},
      // urlStr: "mobile-api/online-test-paper",
      urlStr: "mobile-api/test-paper-list",
      onSuccess: (posts) {
        if (posts.isSuccess) {
          examList.value.clear();
          examList.value = posts.resObject!;
        } else {
          examList.value = [];
        }
        isLoading.value = false;
        update();
      },
      onError: (error) {
        examList.value.clear();
        isLoading.value = false;
      },
      beforeSend: () {},
    );
  }

  Future<void> loadPaperByBookQuestion(int bookId) async {
    isLoading.value = true;
    var token = await prefHandler.getUserToken();
    var categoryId = await prefHandler.getCategoryId();
    ExamProvider().getExamQuestionList(
      data: {"PR_TOKEN": token, "PR_QUERY": "", "PR_BOOK_ID": bookId},
      urlStr: "mobile-api/online-test-paper",
      codeType: "",
      onSuccess: (posts) {
        if (posts.isSuccess) {
          examList.value.clear();
          examList.value.clear();
          examList.value = posts.resObject!;
          examList.value = posts.resObject!;
        } else {
          examList.value = [];
          examList.value = [];
        }
        isLoading.value = false;
        update();
      },
      onError: (error) {
        examList.value.clear();
        examList.value.clear();
        isLoading.value = false;
      },
      beforeSend: () {},
    );
  }

  Future<void> examResult() async {
    isLoading.value = true;
    var token = await prefHandler.getUserToken();
    var data = {
      "PR_TOKEN": token,
      // "PR_TEST_PAPER_ID": paperID.value,
    };

    ExamProvider().resultPartialExam(
      data: data,
      urlStr: "mobile-api/user-data-analysis-report",
      //
      // urlStr: "mobile-api/test-analysis-report",
      codeType: "",
      onSuccess: (posts)async {
        if (posts.isSuccess) {
          analysReport!.value = posts.resObject!;
          await loadExamQuestion();
        }
        isLoading.value = false;
        update();
      },
      onError: (error)async {
        isLoading.value = false;
        await loadExamQuestion();
      },
      beforeSend: () {},
    );
  }

  Future<void> setUserDetails() async {
    categoryID.value = (await prefHandler.getCategoryId())!;
    categoryName.value = (await prefHandler.getCategoryName())!;
    className.value = (await prefHandler.getClassName())!;
    classID.value = (await prefHandler.getClassId())!;

    await examResult();

  }

  @override
  void onInit() {
    setUserDetails();
    super.onInit();
  }
}
