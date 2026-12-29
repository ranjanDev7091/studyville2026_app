import 'package:get/get.dart';
import '../../../app_route/app_pages.dart';
import '../../../db/cache/preference_handler.dart';
import '../exam_details_model.dart';
import '../repo_exam.dart';
import 'live_exam_model.dart';

class LiveExamController extends GetxController {
  Rx<ResultDataWithPaperModel>? analysReport = ResultDataWithPaperModel().obs;
  RxInt isSelectedPosition = 0.obs;
  RxInt attempt = 0.obs;
  RxInt paperID = 0.obs;
  RxInt unattempt = 0.obs;
  RxBool isChanged = false.obs;
  RxBool isLoading = false.obs;
  RxString timeLeft = "0:0".obs;
  RxList<PrQuestion>? prQuestions = <PrQuestion>[].obs;

  String getTimer(double timer, String s) {
    double minute = timer / 60;
    double secoand = timer % 60;
    String m = minute.toString().split(".")[0];
    String s = secoand.toString().split(".")[0];
    timeLeft.value = "$m:$s";
    return "$m:$s";
  }

  Future<void> submitExam() async {
    isLoading.value = true;
    var token = await prefHandler.getUserToken();
    var userID = await prefHandler.getUserId();
    var data = {
      "PR_TOKEN": token,
      "PR_USER": userID,
      "PR_TEST_PAPER": paperID.value,
      "PR_ATTEMPTED": attempt.value,
      "PR_UNATTEMPTED": unattempt.value,
      "PR_TIME_LEFT": timeLeft.value,
      "PR_REVIEW": "",
      "PR_STATUS": 1,
      "PR_TEST_ANSWER": getQuestionResponse()
    };

    ExamProvider().submitExam(
      data: data,
      urlStr: "mobile-api/online-test",
      codeType: "",
      onSuccess: (posts) {
        if (posts.isSuccess) {
          isLoading.value = false;
          examResult(posts.resObject!);
        }

        // update();
      },
      onError: (error) {
        isLoading.value = false;
      },
      beforeSend: () {},
    );
    // isLoading.value = false;
  }

  getQuestionResponse() {
    var data = [];
    attempt.value = 0;
    unattempt.value = 0;
    for (var element in prQuestions!.value) {
      if (element.isAttempt) {
        attempt += 1;
        data.add({
          "PR_QUESTION": element.prQuestionId,
          "PR_ANSWER": element.chooseAnswer,
          "PR_TIME_TAKEN": timeLeft.value
        });
      } else {
        unattempt += 1;
      }
    }
    return data;
  }

  Future<void> examResult(int postRes) async {
    var token = await prefHandler.getUserToken();
    var data = {
      "PR_TOKEN": token,
      "PR_TEST_PAPER_ID": postRes,
    };
    isLoading.value = true;
    ExamProvider().resultPartialExamWithPaper(
      data: data,
      urlStr: "mobile-api/test-analysis-report",
      codeType:"",
      onSuccess: (posts) {
        if (posts.isSuccess) {
          analysReport!.value = posts.resObject!;
          Get.toNamed(Routes.RESULT, arguments: posts.resObject!);
        }
        isLoading.value = false;
      },
      onError: (error) {
        isLoading.value = false;
      },
      beforeSend: () {},
    );
    // isLoading.value = false;
  }

  void setExamQuestion(ExamQuestionDetails examQuestionDetails) {
    prQuestions!.value = examQuestionDetails.prQuestions!;
    paperID.value = examQuestionDetails.prTestPaperId!;
  }

  List<String> getReasonList() {
    List<String> listData = <String>[
      "Exit Without Save",
      "Exit With Save",
      "Other"
    ];

    return listData;
  }
}
