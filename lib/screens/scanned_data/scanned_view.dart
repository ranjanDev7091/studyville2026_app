import 'package:studyville/constant/rs_c.dart';
import 'package:studyville/constant/rs_u.dart';
import 'package:studyville/model/rs_books_model.dart';
import 'package:studyville/screens/rc_book_click_master/books_click_event_binding.dart';
import 'package:studyville/screens/rc_book_click_master/books_click_event_view.dart';
import 'package:studyville/screens/scanned_data/scanned_controller.dart';
import 'package:studyville/screens/scanned_data/scanned_model.dart';
import 'package:studyville/widget/rs_t_i_b.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widget/emoticons.dart';
import '../../widget/rs_l_e_f_sc.dart';
import '../../widget/styles/rs_style.dart';
import '../online_learn/pg_online_learn.dart';

class ScannedPage extends StatelessWidget {
  const ScannedPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ScannedController());
    return ScannedPageState();
  }
}

class ScannedPageState extends GetView<ScannedController> {
  String title;

  ScannedPageState({super.key, this.title = "Scanned Data"});

  @override
  Widget build(BuildContext context) {
    // controller.setUserDetails();
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Align(
            alignment: Alignment.topRight,
            child: Image.asset("assets/images/s_books_circle.png"),
          ),
          Center(
            child: Container(
              child: Column(
                children: [
                  Visibility(
                    visible: !controller.isLoading.value,
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        // TextButton(
                        //     child: Card(
                        //       color: CodebrightColor.cbtPrimarColor,
                        //       child: Padding(
                        //         padding: const EdgeInsets.all(8.0),
                        //         child: CBTTextNew(
                        //           title,
                        //           style:
                        //               TStyle.f10_B.styleWith(color: Colors.white),
                        //         ),
                        //       ),
                        //     ),
                        //     onPressed: () => {controller.loadSubject()}),
                      ],
                    ),
                  ),
                  Expanded(child: homeBody(context)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget homeBody(BuildContext context) {
    return Container(
      child: GetPlatform.isWeb || GetPlatform.isDesktop || GetPlatform.isWindows
          ? _web(context)
          : _mobile(context),
    );
  }

  Widget _web(BuildContext context) {
    return Column(
      children: [
        Expanded(
          flex: 1,
          child: Container(
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: controller.watchListCopy.isEmpty
                      ? Column(
                          children: [
                            Expanded(flex: 1, child: CBTLoaderProgress()),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10.0),
                              child: EmoticonsView(
                                text: "Please add to item for Scanned",
                                button: TextButton(
                                  child: Card(
                                    color: RSColor.cbtPrimarColor,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: RSText(
                                        "Go",
                                        style: TStyle.f10_B.styleWith(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                  onPressed: () => {Get.to(LearnPage())},
                                ),
                              ),
                            ),
                          ],
                        )
                      // : Expanded(
                      //     child: GridView.builder(
                      //       gridDelegate:
                      //           const SliverGridDelegateWithFixedCrossAxisCount(
                      //               crossAxisCount: 2),
                      //       itemCount: controller.watchList.value.length,
                      //       itemBuilder: (context, index) => GestureDetector(
                      //         onTap: () => {
                      //           // controller.onUpdateListClick(index,
                      //           //     isView: controller.isView.value,
                      //           //     isDelete: controller.isDelete.value),
                      //
                      //           // controller.onReady()
                      //         },
                      //         child: WatchListItem(
                      //           post: controller.watchList.value[index]!,
                      //           controller: controller,
                      //           index: index,
                      //           isSelectedPosition:
                      //               controller.isSelectedPosition.value,
                      //         ),
                      //       ),
                      //     ),
                      //   ),
                      : GridView.count(
                          scrollDirection: Axis.vertical,
                          crossAxisCount: 2,
                          children: recentVideo(
                            controller.watchListCopy.value,
                            context,
                          ),
                        ),
                  // SingleChildScrollView(
                  //         child: Column(
                  //           children: [
                  //             Visibility(
                  //               visible:
                  //                   controller.watchListCopy.value.isNotEmpty,
                  //               child: Padding(
                  //                 padding: const EdgeInsets.only(top: 10.0),
                  //                 child: Column(
                  //                   children: recentVideo(
                  //                     controller.watchListCopy.value,
                  //                     context,
                  //                   ),
                  //                 ),
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //       ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _mobile(BuildContext context) {
    return Column(
      children: [
        Expanded(
          flex: 1,
          child: Container(
            child: Column(
              children: [
                Expanded(
                  flex: 1,
                  child: controller.watchList.isEmpty
                      ? Column(
                          children: [
                            Expanded(flex: 1, child: CBTLoaderProgress()),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10.0),
                              child: EmoticonsView(
                                text: "",
                                button: TextButton(
                                  child: Card(
                                    //color: Colors.deepOrange.shade700,
                                    color: RSColor.medieum,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: RSText(
                                        "Refresh",
                                        style: TStyle.f10_B.styleWith(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                  onPressed: () => {controller.loadSubject()},
                                ),
                              ),
                            ),
                          ],
                        )
                      : GridView.count(
                          scrollDirection: Axis.vertical,
                          crossAxisCount: 2,
                          padding: const EdgeInsets.all(16),
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          childAspectRatio: 0.8,
                          children: recentVideo(
                            controller.watchListCopy.value,
                            context,
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  recentVideo(List<BooksData> value, BuildContext context) {
    List<Widget> videoWidget = List.empty(growable: true);
    for (var element in value) {
      videoWidget.add(
        InkWell(
          onTap: () {
            Get.to(
              () => BookClickEvent(element),
              binding: BookClickEventBinding(),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: RSColor.light,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.0),
                      image: DecorationImage(
                        image: NetworkImage(RSUrls.cbtBaseUrl(element.prURL!)),
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                RSText(element.prName!, style: TStyle.f10_S.style, maxLine: 5),
                // RSText(
                //   element.prCategory!.prName!,
                //   style: TStyle.f10_B.style,
                //   maxLine: 5,
                // ),
                // RSText(
                //   element.prClass!.prName! ?? "",
                //   style: TStyle.f10_S.style,
                //   maxLine: 5,
                // ),
              ],
            ),
            /* child: Row(
            children: [
              Container(
                  // height: 150,
                  // width: 150,
                height: 120,
                  width: 120,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      ClipRRect(
                          child: Container(
                        width: 150,
                        margin: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.0),
                          image: DecorationImage(
                            image: NetworkImage(
                                ApiUrls.baseUrlImage(element.prIcon)),
                            fit: BoxFit.cover,
                          ),
                        ),
                      )),
                    ],
                  )),
              SizedBox(width: 5),
              Expanded(
                flex: 2,
                child: Padding(
                  padding: EdgeInsets.only(
                    top: 12,
                    right: 12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // CBTTextNew(
                      //   element.prVideo!.prTopic!.prName!,
                      //   style: TStyle.f10_B
                      //       .styleWith(fontFamily: AppFontsNeo.leagueBold),
                      // ),
                      SizedBox(height: 8),
                      CBTTextNew(
                        element.prName!,
                        style: TStyle.f10_S.styleWith(
                          fontFamily: AppFontsNeo.leagueBold,
                        ),
                        maxLine: 5,
                      ),
                      SizedBox(height: 8),
                      CBTTextNew(
                        element!.prCategory!.prName!,
                        style: TStyle.f10_B.styleWith(
                          fontFamily: AppFontsNeo.leagueBold,
                        ),
                        maxLine: 5,
                      ),
                      SizedBox(height: 8),
                      CBTTextNew(
                        element.prClass!.prName! ?? "",
                        style: TStyle.f10_S.styleWith(
                          fontFamily: AppFontsNeo.leagueBold,
                        ),
                        maxLine: 5,
                      ),
                      // SizedBox(height: 8),
                    ],
                  ),
                ),
              )
            ],
          ),*/
          ),
        ),
      );
    }

    return videoWidget;
  }
}
