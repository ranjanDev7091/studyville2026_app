import 'package:studyville/screens/online_exam/result/result_view_controller.dart';
import 'package:studyville/widget/rs_t_i_b.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widget/rs_app_bar.dart';
import '../../../widget/styles/rs_style.dart';
import '../online_live_exam/live_exam_model.dart';

class ResultView extends StatelessWidget {
  const ResultView({super.key});

  @override
  Widget build(BuildContext context) {
    return ResultViewState();
  }
}

class ResultViewState extends GetView<ResultController> {
  ResultDataWithPaperModel? result;

  ResultViewState({super.key});

  @override
  Widget build(BuildContext context) {
    result = Get.arguments;
    return WillPopScope(
      onWillPop: () async {
        Get.back();
        Get.back();
        Get.back();

        return true;
      },
      child: Scaffold(
        appBar: CbtAppBarCBT(
          title: Row(
            children: [
              Expanded(
                child: RSText(
                  result!.prUserData!.prResultData!.prTestPaper!.prName!,
                  style: TStyle.f16_B.style,
                ),
              ),
            ],
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: Column(
              children: [
                Card(
                  color: Colors.yellow.shade50,
                  margin: const EdgeInsets.all(8),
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
                                result!
                                    .prUserData!.prResultData!.prUser!.prName!,
                                style: TStyle.f14_B.style,
                              ),
                            ],
                          ),
                        ),
                        // Row(
                        //   children: [
                        //     Icon(
                        //       Icons.do_not_disturb_on_total_silence,
                        //       color: Colors.blueAccent,
                        //       size: 24,
                        //     ),
                        //     SizedBox(
                        //       width: 6,
                        //     ),
                        //     Expanded(
                        //       child: CBTTextNew(
                        //         "Test Attempted",
                        //         style: TStyle.f10_B.styleWith(
                        //           fontFamily: AppFontsNeo.leagueBold,
                        //         ),
                        //       ),
                        //     ),
                        //     CBTTextNew(
                        //       result.prAttemptedQues!.toString(),
                        //       style: TStyle.f12_B.styleWith(
                        //           fontFamily: AppFontsNeo.leagueBold,
                        //           color: Colors.blueAccent),
                        //     )
                        //   ],
                        // ),
                        Padding(
                          padding: const EdgeInsets.only(left: 30.0, right: 10),
                          child: Container(
                            height: 0.5,
                            width: MediaQuery.of(Get.context!).size.width,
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
                              result!.prUserData!.prResultData!.prTotalCurrect
                                  .toString(),
                              style: TStyle.f10_B.style,
                            )
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 30.0, right: 10),
                          child: Container(
                            height: 0.5,
                            width: MediaQuery.of(Get.context!).size.width,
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
                              result!.prUserData!.prResultData!.prTotalIncurrect
                                  .toString(),
                              style: TStyle.f12_B.style,
                            )
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 30.0, right: 10),
                          child: Container(
                            height: 0.5,
                            width: MediaQuery.of(Get.context!).size.width,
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
                              result!.prUserData!.prResultData!.prAttempted
                                  .toString(),
                              style: TStyle.f12_B.style,
                            )
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 30.0, right: 10),
                          child: Container(
                            height: 0.5,
                            width: MediaQuery.of(Get.context!).size.width,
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
                              result!.prUserData!.prResultData!.prUnattempted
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
                  margin: const EdgeInsets.all(8),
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
                              Expanded(
                                child: RSText(
                                  "Ranks",
                                  style: TStyle.f18_B.style,
                                ),
                              ),
                              RSText(
                                "Your Rank ${result!.prUserData!.prRank.toString()}",
                                style: TStyle.f14_B.style),
                            ],
                          ),
                        ),
                        Column(
                          children: getRankData(),
                        ),
                      ],
                    ),
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }

  getRankData() {
    List<Widget> listW = List.empty(growable: true);
    listW.add(SizedBox(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Expanded(
              child: RSText(
                "Name",
                style: TStyle.f14_B.style,
              ),
            ),
            Expanded(
              child: RSText(
                "Rank",
                style: TStyle.f14_B.style,
              ),
            ),
            Expanded(
              child: RSText(
                "Marks",
                style: TStyle.f14_B.style,
              ),
            ),
          ],
        ),
      ),
    ));

    for (int i = 0; i < result!.prRanks!.length; i++) {
      var element = result!.prRanks![i];

      listW.add(SizedBox(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: RSText(
                  element.prName!,
                  style: TStyle.f12_B.style,
                ),
              ),
              Expanded(
                child: RSText(
                  element.prRank!.toString(),
                  style: TStyle.f12_B.style,
                ),
              ),
              Expanded(
                child: RSText(
                  element.prMarks!.toString(),
                  style: TStyle.f12_B.style,
                ),
              ),
            ],
          ),
        ),
      ));
    }
    return listW;
  }
}
