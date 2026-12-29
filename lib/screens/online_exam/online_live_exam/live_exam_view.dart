import 'package:studyville/widget/rs_t_i_b.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:timer_count_down/timer_count_down.dart';
import '../../../utils/rs_m.dart';
import '../../../widget/rs_app_bar.dart';
import '../../../widget/styles/rs_style.dart';
import 'package:custom_radio_grouped_button/custom_radio_grouped_button.dart';

import '../exam_details_model.dart';
import 'live_exam_controller.dart';

class LiveExamView extends StatelessWidget {
  final ExamQuestionDetails examQuestionDetails;
  bool isSolution;

  LiveExamView({super.key, required this.examQuestionDetails, this.isSolution = false});

  @override
  Widget build(BuildContext context) {
    Get.put(LiveExamController());
    return LiveExamState(
        examQuestionDetails: examQuestionDetails, isSolution: isSolution);
  }
}

class LiveExamState extends GetView<LiveExamController> {
  final ExamQuestionDetails examQuestionDetails;
  bool isSolution;

  LiveExamState({super.key, required this.examQuestionDetails, this.isSolution = false});

  @override
  Widget build(BuildContext context) {
    controller.setExamQuestion(examQuestionDetails);
    return WillPopScope(
      onWillPop: () async {
        if (isSolution) {
          return true;
        }
        Get.bottomSheet(
            Container(
              child: Card(
                margin: const EdgeInsets.all(8),
                color: Colors.white,
                child: ListView.builder(
                  itemCount: controller.getReasonList().length,
                  itemBuilder: (context, index) => GestureDetector(
                    onTap: () => {},
                    child: ListTile(
                      onTap: () {
                        Get.back();
                        Get.back();
                        Get.back();
                      },
                      title: RSText(
                        controller.getReasonList()[index],
                        style: TStyle.f16_B.style,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            enableDrag: true);
        return false;
      },
      child: Obx(() => controller.isChanged.value
          ? _widgetScaff(isSolution)
          : _widgetScaff(isSolution)),
    );
  }

  Widget _widgetScaff(bool isSolution) {
    return Scaffold(
      appBar: CbtAppBarCBT(
        title: Row(
          children: [
            Expanded(
              child: RSText(
                examQuestionDetails.prName!,
                style:
                    TStyle.f16_B.style,
              ),
            ),
            Visibility(
              visible: !isSolution,
              child: SizedBox(
                height: 30,
                child: Card(
                  color: Colors.teal.shade400,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 2.0, horizontal: 8),
                    child: Countdown(
                      seconds:
                          int.parse(examQuestionDetails.prTimeDuration!) * 60,
                      build: (BuildContext context, double time) => RSText(
                        controller.getTimer(
                            time, examQuestionDetails.prTimeDuration!),
                        textAlign: TextAlign.center,
                        style: TStyle.f10_B.styleWith(color: Colors.white),
                      ),
                      interval: const Duration(seconds: 1),
                      onFinished: () {},
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: SizedBox(
                height: 40,
                child: Visibility(
                  visible: controller.isSelectedPosition.value > 0,
                  child: ElevatedButton(
                      style: RSStyle.raisedButtonStyle(Colors.green),
                      onPressed: () {
                        controller.isChanged.value = false;
                        controller.isSelectedPosition.value -= 1;
                        controller.isChanged.value = false;
                        if (isSolution) {
                          controller.isLoading.value = true;
                          controller.isLoading.value = false;
                        }
                      },
                      child: RSText(
                        "Previous",
                        style: TStyle.f16_B.styleWith(color: Colors.white),
                      )),
                ),
              ),
            ),
            const Expanded(flex: 1, child: SizedBox()),
            Expanded(
              flex: 2,
              child: SizedBox(
                height: 40,
                child: examQuestionDetails.prQuestions!.length ==
                        (controller.isSelectedPosition.value + 1)
                    ? Visibility(
                        visible: !isSolution,
                        child: ElevatedButton(
                            style: RSStyle.raisedButtonStyle(Colors.teal),
                            onPressed: () => {controller.submitExam()},
                            child: RSText(
                              "Submit",
                              style:
                                  TStyle.f16_B.styleWith(color: Colors.white),
                            )),
                      )
                    : ElevatedButton(
                        style: RSStyle.raisedButtonStyle(Colors.green),
                        onPressed: () {
                          controller.isChanged.value = false;
                          controller.isSelectedPosition.value += 1;
                          controller.isChanged.value = true;
                          if (isSolution) {
                            controller.isLoading.value = true;
                            controller.isLoading.value = false;
                          }
                        },
                        child: RSText(
                          "Next",
                          style: TStyle.f16_B.styleWith(color: Colors.white),
                        )),
              ),
            ),
          ],
        ),
      ),
      body: Obx(() => controller.isLoading.value
          ? const Center(
              child: SizedBox(
                height: 30,
                width: 30,
                child: CircularProgressIndicator(),
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: Container(
                  child: Column(
                    children: [
                      Expanded(
                        child: Container(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    RSText(
                                        "${controller.isSelectedPosition.value + 1} . ",
                                        style: TStyle.f16_B.style),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          RSText(
                                            examQuestionDetails
                                                .prQuestions![controller
                                                    .isSelectedPosition.value]
                                                .prQuestion!,
                                            style: TStyle.f16_B.style,
                                          ),
                                          RSText(
                                            examQuestionDetails
                                                .prQuestions![controller
                                                    .isSelectedPosition.value]
                                                .prDescription!,
                                            style: TStyle.f14_R.style,
                                          ),
                                        ],
                                      ),
                                    ),
                                    RSText(
                                        examQuestionDetails.prQuestions![controller.isSelectedPosition.value].prMarks!,
                                        style: TStyle.f16_B.style),
                                  ],
                                ),
                                CustomRadioButton(
                                  enableShape: false,
                                  elevation: 0,
                                  wrapAlignment: WrapAlignment.start,

                                  defaultSelected: isSolution
                                      ? /*examQuestionDetails
                                          .prQuestions![controller
                                              .isSelectedPosition.value]
                                          .prUserAnswer*/
                                      null
                                      : examQuestionDetails
                                              .prQuestions![controller
                                                  .isSelectedPosition.value]
                                              .isAttempt
                                          ? examQuestionDetails
                                              .prQuestions![controller
                                                  .isSelectedPosition.value]
                                              .chooseAnswer
                                          : null,
                                  enableButtonWrap: false,
                                  horizontal: true,

                                  // width: 120,
                                  autoWidth: true,
                                  unSelectedColor:
                                      Theme.of(Get.context!).canvasColor,
                                  buttonLables: [
                                    (examQuestionDetails.prQuestions![controller.isSelectedPosition.value].prFirstOption!),
                                    (examQuestionDetails.prQuestions![controller.isSelectedPosition.value].prSecondOption!),
                                    (examQuestionDetails.prQuestions![controller.isSelectedPosition.value].prThirdOption!),
                                    (examQuestionDetails.prQuestions![controller.isSelectedPosition.value].prFourthOption!),
                                  ],
                                  buttonValues: [
                                    (examQuestionDetails.prQuestions![controller.isSelectedPosition.value].prFirstOption!),
                                    (examQuestionDetails.prQuestions![controller.isSelectedPosition.value].prSecondOption!),
                                    (examQuestionDetails.prQuestions![controller.isSelectedPosition.value].prThirdOption!),
                                    (examQuestionDetails.prQuestions![controller.isSelectedPosition.value].prFourthOption!),
                                  ],
                                  radioButtonValue: (value) {
                                    controller.isChanged.value = false;
                                    examQuestionDetails
                                        .prQuestions![
                                            controller.isSelectedPosition.value]
                                        .isAttempt = true;
                                    examQuestionDetails
                                        .prQuestions![
                                            controller.isSelectedPosition.value]
                                        .chooseAnswer = value;
                                    controller.isChanged.value = true;
                                  },

                                  selectedColor: Theme.of(Get.context!)
                                      .colorScheme
                                      .secondary,
                                  // Theme.of(context).canvasColor,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Visibility(
                            visible: examQuestionDetails
                                .prQuestions![
                                    controller.isSelectedPosition.value]
                                .prUserAnswer!
                                .isNotEmpty,
                            child: RSText(
                              "Your Answer : ${examQuestionDetails.prQuestions![controller.isSelectedPosition.value].prUserAnswer!}",
                              style: TStyle.f16_B.style,
                              maxLine: 2,
                            ),
                          ),
                          Visibility(
                            visible: examQuestionDetails
                                .prQuestions![
                                    controller.isSelectedPosition.value]
                                .prAnswer!
                                .isNotEmpty,
                            child: RSText(
                              "Correct Answer : ${examQuestionDetails.prQuestions![controller.isSelectedPosition.value].prAnswer!}",
                              maxLine: 2,
                            ),
                          ),
                          Visibility(
                            visible: examQuestionDetails
                                .prQuestions![
                                    controller.isSelectedPosition.value]
                                .prDescription!
                                .isNotEmpty,
                            child: RSText(
                              "Description : ${examQuestionDetails.prQuestions![controller.isSelectedPosition.value].prDescription!}",
                              maxLine: 3,
                            ),
                          ),
                          Visibility(
                            visible: examQuestionDetails
                                .prQuestions![
                                    controller.isSelectedPosition.value]
                                .prDifficulty!
                                .isNotEmpty,
                            child: RSText(
                              "Question Level : ${examQuestionDetails.prQuestions![controller.isSelectedPosition.value].prDifficulty!}",
                              maxLine: 1,
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
            )),
    );
  }
}
