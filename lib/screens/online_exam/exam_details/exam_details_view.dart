
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../widget/rs_app_bar.dart';
import '../../../widget/rs_t_i_b.dart';
import '../../../widget/styles/rs_style.dart';
import '../model_exam.dart';
import 'exam_details_controller.dart';

class ExamDetailsPage extends StatelessWidget {
  ExamQuestionList item;
  bool isSolution;

  ExamDetailsPage({super.key, required this.item, this.isSolution = false});

  @override
  Widget build(BuildContext context) {
    Get.put(ExamDetailsController());
    return ExamDetailsPageState(
      item: item,
      isSolution: isSolution,
    );
  }
}

class ExamDetailsPageState extends GetView<ExamDetailsController> {
  ExamQuestionList item;
  bool isSolution;

  ExamDetailsPageState({super.key, required this.item, this.isSolution = false});

  @override
  Widget build(BuildContext context) {
    controller.loadExamQuestion(item,isSolution);
    return Obx(() => controller.isLoading.value
        ? Scaffold(
            appBar: CbtAppBar(
              title: item.prName!, onBackData: () { Get.back(); },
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
            appBar: CbtAppBar(
              title: item.prName!, onBackData: () { Get.back(); },
            ),
            bottomNavigationBar: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                height: 45,
                // width: 200,
                child: isSolution
                    ? ElevatedButton(
                        style: RSStyle.raisedButtonStyle(Colors.teal),
                        onPressed: () => controller.startExam(isSolution),
                        child: RSText(
                          "Solution",
                          style: TStyle.f16_B.styleWith(color: Colors.white),
                        ),
                      )
                    : ElevatedButton(
                        style: RSStyle.raisedButtonStyle(Colors.green),
                        onPressed: () => controller.startExam(isSolution),
                        child: RSText(
                          "Start Test",
                          style: TStyle.f16_B.styleWith(color: Colors.white),
                        )),
              ),
            ),
            body: Obx(
              () => controller.isLoading.value
                  ? const CircularProgressIndicator()
                  : Center(
                      child: Container(
                        child: Column(
                          children: [
                            Expanded(
                              child: homeBody(context),
                            ),
                          ],
                        ),
                      ),
                    ),
            )));
  }

  Widget homeBody(BuildContext context) {
    return Container(
      child: _mobile(context),
    );
  }

  Widget _mobile(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.newspaper_outlined,
                    color: Colors.purple,
                    size: 120,
                  ),
                  const SizedBox(
                    width: 6,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        RSText(
                          controller.examQuestionDetails.value.prName ?? "",
                          style: TStyle.f16_B.style,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      RSText(
                        controller.examQuestionDetails.value.prTotalQuestions ?? "",
                        style: TStyle.f16_B.style,
                      ),
                      RSText(
                        'Question',
                        style: TStyle.f12_B.style,
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 1,
                  height: 30,
                  color: Colors.grey,
                ),
                Expanded(
                  child: Column(
                    children: [
                      RSText(
                        '${controller.examQuestionDetails.value.prTimeDuration ?? ""} min',
                        style: TStyle.f16_B.style,
                      ),
                      RSText(
                        'Duration',
                        style: TStyle.f12_B.style,
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 1,
                  height: 30,
                  color: Colors.grey,
                ),
                Expanded(
                  child: Column(
                    children: [
                      RSText(
                        controller.examQuestionDetails.value.prTotalMarks ?? "",
                        style: TStyle.f16_B.style,
                      ),
                      RSText(
                        'Marks',
                        style: TStyle.f12_B.style,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Visibility(
                  visible: controller
                      .examQuestionDetails.value.prDescription!.isNotEmpty,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8.0, vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: RSText(
                            controller.examQuestionDetails.value.prDescription!,
                            style: TStyle.f12_R.style,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                Visibility(
                  visible: controller
                      .examQuestionDetails.value.prInstruction!.isNotEmpty,
                  child: RSText(
                    "Instructions",
                    style: TStyle.f16_B.style,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: RSText(
                    controller.examQuestionDetails.value.prInstruction ?? "",
                    style: TStyle.f12_R.style,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }


}
