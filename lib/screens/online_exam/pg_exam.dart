
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constant/rs_c.dart';
import '../../widget/rs_app_bar.dart';
import '../../widget/rs_t_i_b.dart';
import '../../widget/styles/rs_style.dart';
import 'controller_exam.dart';
import 'exam_details/exam_details_view.dart';
import 'model_exam.dart';

class ExamPage extends StatelessWidget {
  String title;
  int bookId;
  List<ExamQuestionList> examList;

  ExamPage(
      {super.key, this.title = "Online Exam", this.bookId = 0, required this.examList});

  @override
  Widget build(BuildContext context) {
    Get.put(ExamController());
    return ExamPageState(
      title: title,
      bookId: bookId,
      examList: examList,
    );
  }
}

class ExamPageState extends GetView<ExamController> {
  String title;
  int bookId;
  List<ExamQuestionList> examList;

  ExamPageState(
      {super.key, this.title = "Online Exam", this.bookId = 0, required this.examList});

  @override
  Widget build(BuildContext context) {
    controller.loadExamQuestion();
    return Obx(() => controller.isLoading.value
        ? Scaffold(
          backgroundColor: const Color(0xffF5E6C7),
            appBar: CbtAppBar(
              title: title, onBackData: () { Get.back(); },
            ),
            body: const Center(
              child: SizedBox(
                width: 30,
                height: 30,
                child: CircularProgressIndicator(),
              ),
            ),
          )
        : Scaffold(
            backgroundColor: const Color(0xffF5E6C7),
            appBar: CbtAppBar(
              title: title, onBackData: () { Get.back(); },
            ),
            body: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
              child: Column(
                children: [
                  tabsWidget(context),
                  Expanded(
                    child: homeBody(context),
                  ),
                ],
              ),
            ),
          ));
  }

  Widget homeBody(BuildContext context) {
    return Container(
      child: _mobile(context),
    );
  }

  Widget tabsWidget(BuildContext context) {
    return SizedBox(
        width: MediaQuery.of(context).size.width,
        child: Obx(
          () => CupertinoSegmentedControl<String>(
            children: tabs([
              "Analysis",
              "Unattempted",
              "Attempted",
              "Recommended"
            ]),
            // padding: EdgeInsets.only(bottom: 8,top: 8),
            borderColor: const Color(0xffD69A1E),
            selectedColor: const Color(0xffD69A1E),
            padding: const EdgeInsets.only(bottom: 3, top: 3),
            pressedColor: const Color(0xffD69A1E),
            unselectedColor: Colors.white,
            onValueChanged: (String val) {
              controller.sharedValue.value = val;
              controller.onUpdateValue(val);
            },
            groupValue: controller.sharedValue.value,
          ),
        ));
  }

  Map<String, Widget> tabs(List<String> getDcs) {
    Map<String, Widget> data = {};
    for (var i = 0; i < getDcs.length; i++) {
      data[getDcs[i]] = getDcs[i] == controller.sharedValue.value
          ? RSText(
              getDcs[i],
              style: TStyle.f8_B.styleWith(color: Colors.white),
            )
          : RSText(
              getDcs[i],
              style:
                  TStyle.f8_B.styleWith(color: RSColor.cbtPrimarColor),
            );
    }
    return data;
  }

  Widget _mobile(BuildContext context) {
    return controller.sharedValue.value == "Analysis"
        ? analysis(context)
        : Column(
            children: [
              Expanded(
                flex: 1,
                child: Column(
                                  children: getExamList(controller.examList.value),
                                ),
              ),
            ],
          );
  }


  Widget analysis(BuildContext context) {
    return Column(
      children: [
        Card(
          color: Colors.yellow.shade50,
          margin: const EdgeInsets.symmetric(vertical: 8),
          shadowColor: Colors.grey,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      RSText(
                        "Report Card of ",
                        style: TStyle.f14_S.style,
                      ),
                      RSText(
                        controller.analysReport!.value.prUser!.prName ?? "",
                        style: TStyle.f14_B.style,
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.do_not_disturb_on_total_silence,
                      color: Colors.blueAccent,
                      size: 24,
                    ),
                    const SizedBox(
                      width: 6,
                    ),
                    Expanded(
                      child: RSText(
                        "Test Attempted",
                        style: TStyle.f10_B.style,
                      ),
                    ),
                    RSText(
                      controller.analysReport!.value.prTestAttempted!
                          .toString(),
                      style: TStyle.f12_B.style,
                    )
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 30.0, right: 10),
                  child: Container(
                    height: 0.5,
                    width: MediaQuery.of(context).size.width,
                    color: Colors.grey.shade200,
                  ),
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.done_all,
                      color: Colors.green,
                      size: 24,
                    ),
                    const SizedBox(
                      width: 6,
                    ),
                    Expanded(
                      child: RSText(
                        "Correct Answers",
                        style: TStyle.f10_B.style,
                      ),
                    ),
                    RSText(
                      controller.analysReport!.value.prCurrectAnswers!
                          .toString(),
                      style: TStyle.f10_B.style,
                    )
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 30.0, right: 10),
                  child: Container(
                    height: 0.5,
                    width: MediaQuery.of(context).size.width,
                    color: Colors.grey.shade200,
                  ),
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.cancel_outlined,
                      color: Colors.red,
                      size: 24,
                    ),
                    const SizedBox(
                      width: 6,
                    ),
                    Expanded(
                      child: RSText(
                        "Incorrect Answers",
                        style: TStyle.f10_B.style,
                      ),
                    ),
                    RSText(
                      controller.analysReport!.value.prIncurrectAnswers!
                          .toString(),
                      style: TStyle.f12_B.style,
                    )
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 30.0, right: 10),
                  child: Container(
                    height: 0.5,
                    width: MediaQuery.of(context).size.width,
                    color: Colors.grey.shade200,
                  ),
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.query_stats,
                      color: Colors.greenAccent,
                      size: 24,
                    ),
                    const SizedBox(
                      width: 6,
                    ),
                    Expanded(
                      child: RSText(
                        "Question Attempted",
                        style: TStyle.f10_B.style,
                      ),
                    ),
                    RSText(
                      controller.analysReport!.value.prAttemptedQues!
                          .toString(),
                      style: TStyle.f12_B.style,
                    )
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 30.0, right: 10),
                  child: Container(
                    height: 0.5,
                    width: MediaQuery.of(context).size.width,
                    color: Colors.grey.shade200,
                  ),
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.not_interested_outlined,
                      color: Colors.black,
                      size: 24,
                    ),
                    const SizedBox(
                      width: 6,
                    ),
                    Expanded(
                      child: RSText(
                        "Question Unattempted",
                        style: TStyle.f10_B.style,
                      ),
                    ),
                    RSText(
                      controller.analysReport!.value.prUnattemptedQues!
                          .toString(),
                      style: TStyle.f10_B.style,
                    )
                  ],
                ),
              ],
            ),
          ),
        ),
        Card(
          color: Colors.brown.shade50,
          margin: const EdgeInsets.symmetric(vertical: 8),
          shadowColor: Colors.grey,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      RSText(
                        "Spent Learning ",
                        style: TStyle.f14_S.style,
                      ),
                      RSText(
                        "",
                        style: TStyle.f14_B.style,
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.slow_motion_video_outlined,
                      color: Colors.purple,
                      size: 24,
                    ),
                    const SizedBox(
                      width: 6,
                    ),
                    Expanded(
                      child: RSText(
                        "Videos Watched",
                        style: TStyle.f10_B.style,
                      ),
                    ),
                    RSText(
                      controller.analysReport!.value.prWatchVideos!.toString(),
                      style: TStyle.f12_B.style,
                    )
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 30.0, right: 10),
                  child: Container(
                    height: 0.5,
                    width: MediaQuery.of(context).size.width,
                    color: Colors.grey.shade200,
                  ),
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.picture_as_pdf,
                      color: Colors.green,
                      size: 24,
                    ),
                    const SizedBox(
                      width: 6,
                    ),
                    Expanded(
                      child: RSText(
                        "Docs Viewed",
                        style: TStyle.f10_B.style,
                      ),
                    ),
                    RSText(
                      controller.analysReport!.value.prWatchDoc?.toString() ??
                          "0",
                      style: TStyle.f10_B.style,
                    )
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 30.0, right: 10),
                  child: Container(
                    height: 0.5,
                    width: MediaQuery.of(context).size.width,
                    color: Colors.grey.shade200,
                  ),
                ),
              ],
            ),
          ),
        ),
        Card(
          color: Colors.teal.shade50,
          margin: const EdgeInsets.symmetric(vertical: 8),
          shadowColor: Colors.grey,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          RSText(
                            "Percentile ",
                            style: TStyle.f14_S.style,
                          ),
                          RSText(
                            "38.9%",
                            style: TStyle.f14_B.style,
                          ),
                        ],
                      ),
                      RSText(
                        "504 students(out of 1205) are scorin less than you ",
                        style: TStyle.f10_S.style,
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.request_quote_outlined,
                      color: Colors.purple,
                      size: 24,
                    ),
                    const SizedBox(
                      width: 6,
                    ),
                    Expanded(
                      child: RSText(
                        "Attempt ",
                        style: TStyle.f10_B.style,
                      ),
                    ),
                    RSText(
                      "41.43%",
                      style: TStyle.f12_B.style,
                    )
                  ],
                ),
                RSText(
                  "you have attempted 29 question in 6 tests",
                  style: TStyle.f12_B.style,
                  maxLine: 4,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 30.0, right: 10),
                  child: Container(
                    height: 0.5,
                    width: MediaQuery.of(context).size.width,
                    color: Colors.grey.shade200,
                  ),
                ),
              ],
            ),
          ),
        )]);
  }

  List<Widget> getExamList(List<ExamQuestionList> examList) {
    List<Widget> resWidget = List.empty(growable: true);

    for (var element in examList) {
      resWidget.add(InkWell(
        onTap: () => {
          if (controller.sharedValue.value != "Attempted")
            {Get.to(ExamDetailsPage(item: element, isSolution: false))},
        },
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(16)),
          child: Row(
            children: [
              const Icon(
                Icons.newspaper_outlined,
                color: Colors.purple,
                size: 32),
              const SizedBox(width: 6),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    RSText(
                      element.prName ?? "",
                      style: TStyle.f12_M.style,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              RSText(
                                '${element.prQuestions!.length ?? ""} Question',
                                style: TStyle.f10_M.style,
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              RSText(
                                '${element.prTimeDuration ?? ""} min',
                                style: TStyle.f10_M.style,
                              ),
                            ],
                          ),
                        ),
                        Visibility(
                          visible:
                              controller.sharedValue.value == "Attempted",
                          child: InkWell(
                            onTap: () {
                              Get.to(ExamDetailsPage(
                                  item: element, isSolution: false));
                            },
                            child: Card(
                              elevation:3,
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(5)),
                                side: BorderSide(
                                  color: RSColor.warning,
                                ),
                              ),
                              color: RSColor.warning,
                              child: Padding(
                                padding: const EdgeInsets.all(5.0),
                                child: RSText(
                                  "Try Again",
                                  style: TStyle.f10_M.style.copyWith(color:Colors.white),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Visibility(
                          visible:
                              controller.sharedValue.value == "Attempted",
                          child: InkWell(
                            onTap: () {
                              Get.to(ExamDetailsPage(
                                  item: element, isSolution: true));
                            },
                            child: Card(
                              elevation:3,
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(5)),
                                side: BorderSide(
                                  color: RSColor.warning,
                                ),
                              ),
                              color: RSColor.warning,
                              child: Padding(
                                padding: const EdgeInsets.all(5.0),
                                child: RSText(
                                  "Solution",
                                  style: TStyle.f10_M.style.copyWith(color:Colors.white),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ));
    }

    return resWidget;
  }
}
