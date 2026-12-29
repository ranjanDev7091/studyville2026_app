import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constant/rs_c.dart';
import '../../constant/rs_u.dart';
import '../../widget/emoticons.dart';
import '../../widget/rs_app_bar.dart';
import '../../widget/rs_l_e_f_sc.dart';
import '../../widget/rs_t_i_b.dart';
import '../../widget/styles/rs_style.dart';
import 'flash_card_list_controller.dart';
import 'flash_card_list_model.dart';

class FlashCardGrid extends GetView<FlashCardGridController> {
  String title;

  FlashCardGrid({super.key, this.title = "Flash Card"});

  @override
  Widget build(BuildContext context) {
    controller.loadSubject();
    return Scaffold(
        backgroundColor: const Color(0xFFF5E6C7),
        appBar: CbtAppBar(
          title: title, onBackData: () { Get.back(); },
        ),
        body: Obx(
          () => controller.flashCardListCopy.isEmpty
              ? Column(
                  children: [
                    Expanded(
                      flex: 1,
                      child: CBTLoaderProgress(
                      ),
                    ),
                  ],
                )
              : Center(
                  child: Column(
                    children: [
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
      child: GetPlatform.isWeb||GetPlatform.isDesktop||GetPlatform.isWindows ? _web(context) : _mobile(context),
    );
  }

  Widget _web(BuildContext context) {
    return Column(
      children: [
        Expanded(
          flex: 1,
          child: Row(
                      children: [
          Expanded(
            flex: 1,
            child: controller.flashCardListCopy.isEmpty
                ? Column(
                    children: [
                      Expanded(
                        flex: 1,
                        child: CBTLoaderProgress()),
                    ],
                  )
                : SingleChildScrollView(
                    child: Column(
                      children: [
                        Visibility(
                          visible:
                              controller.flashCardListCopy.value.isNotEmpty,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: Column(
                              children: recentVideo(
                                controller.flashCardListCopy.value,
                                context,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
                      ],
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
          child: Column(
                      children: [
          Expanded(
            flex: 1,
            child: controller.flashCardListCopy.isEmpty
                ? Column(
                    children: [
                      Expanded(
                        flex: 1,
                        child: CBTLoaderProgress(

                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10.0),
                        child: EmoticonsView(
                          text: "",
                          button: TextButton(
                              child: Card(
                                color: RSColor.cbtPrimarColor,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: RSText(
                                    "Refresh",
                                    style: TStyle.f10_B
                                        .styleWith(color: Colors.white),
                                  ),
                                ),
                              ),
                              onPressed: () => {controller.loadSubject()}),
                        ),
                      ),
                    ],
                  )
                // : Expanded(
                //     child: ListView.builder(
                //     itemCount: controller.watchList.length,
                //     itemBuilder: (context, index) => GestureDetector(
                //       onTap: () => {},
                //       child: WatchListItem(
                //         post: controller.watchList.value[index]!,
                //         controller: controller,
                //         index: index,
                //         isSelectedPosition:
                //             controller.isSelectedPosition.value,
                //       ),
                //     ),
                //   )),
                : SingleChildScrollView(
                    child: Column(
                      children: [
                        Visibility(
                          visible:
                              controller.flashCardListCopy.value.isNotEmpty,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: Column(
                              children: recentVideo(
                                controller.flashCardListCopy.value,
                                context,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
                      ],
                    ),
        ),
      ],
    );
  }

  recentVideo(List<FlashCardGridModel> value, BuildContext context) {
    List<Widget> videoWidget = List.empty(growable: true);
    for (var element in value) {
      videoWidget.add(InkWell(
        onTap: () => controller.loadSubjectClick(bookID: element.prBookId!.toString()),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 8,horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: const Color(0xFFEED39D),
              /*boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                offset: Offset(0.5,0.5), //Offset
                blurRadius: 5.0,
                spreadRadius: 1.0), //BoxShadow
              BoxShadow(
                color: Colors.white,
                offset: Offset(0.0, 0.0),
                blurRadius: 0,
                spreadRadius: 0
              )]*/),
          child: Row(
            children: [
              SizedBox(
                  height: 150,
                  width: 120,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      ClipRRect(
                          child: Container(
                        width: 120,
                        margin: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.0),
                          image: DecorationImage(
                            image: CachedNetworkImageProvider(
                                RSUrls.cbtBaseUrl(element.prIcon ?? "")),
                            fit: BoxFit.cover)))),
                      const Visibility(
                        visible: true,
                        child: Icon(
                          Icons.play_circle_outline,
                          color: Colors.white,
                          size: 35))])),
              const SizedBox(width: 8),
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.only(top: 12, right: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RSText(
                        element.prName!,
                        style: TStyle.f14_B.style),
                      const SizedBox(height: 8),
                      RSText(
                        element.prSubject!.prName!,
                        style: TStyle.f12_S.style,
                        maxLine: 5),
                      const SizedBox(height: 8),
                      RSText(
                        element.prCategory!.prName!,
                        style: TStyle.f12_B.style,
                        maxLine: 5),
                      const SizedBox(height: 8),
                      RSText(
                        element.prClass!.prName ?? "",
                        style: TStyle.f12_S.style,
                        maxLine: 5),
                      const SizedBox(height: 8)
                    ]
                  )
                )
              )
            ]
          )
        )
      ));
    }

    return videoWidget;
  }
}
