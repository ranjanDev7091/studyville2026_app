import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:studyville/screens/my_watch_list/watch_list_model.dart';
import 'package:studyville/screens/my_watch_list/watch_list_video.dart';

import '../../constant/rs_c.dart';
import '../../widget/emoticons.dart';
import '../../widget/rs_l_e_f_sc.dart';
import '../../widget/rs_t_i_b.dart';
import '../../widget/styles/rs_style.dart';
import '../online_learn/pg_online_learn.dart';
import 'controller_watchlist.dart';

class WatchListPage extends StatelessWidget {
  const WatchListPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(WatchListController());
    return WatchListPageState();
  }
}

class WatchListPageState extends GetView<WatchListController> {
  String title;

  WatchListPageState({super.key, this.title = "My Watchlist"});

  @override
  Widget build(BuildContext context) {
    controller.getDeviceInfo();
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Align(
            alignment: Alignment.bottomRight,
            child: Image.asset("assets/images/watchlist_circle.png"),
          ),
          Center(
            child: Column(
              children: [
                Visibility(
                  visible: !controller.isLoading.value,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                          color: const Color(0xffD69A1E),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: RSText(
                              title,
                              style: TStyle.f10_B.styleWith(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        onPressed: () => {controller.loadSubject()},
                      ),
                    ],
                  ),
                ),
                Expanded(child: homeBody(context)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget homeBody(BuildContext context) {
    return Container(
      child:
          GetPlatform.isWeb ||
              GetPlatform.isDesktop ||
              GetPlatform.isWindows ||
              controller.isTv.value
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
                            Expanded(
                              flex: 1,
                              child: CBTLoaderProgress(
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10.0),
                              child: EmoticonsView(
                                text: "Please add to item for watchlist",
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
                      : GridView.count(
                          crossAxisCount: 4,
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

  Widget _mobile(BuildContext context) {
    return Column(
      children: [
        Expanded(
          flex: 1,
          child: Column(
            children: [
              Expanded(
                flex: 1,
                child: controller.watchList.isEmpty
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
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  color: const Color(0xffD69A1E),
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
                    // : SingleChildScrollView(
                    //     child: Column(
                    //       children: [
                    //         Visibility(
                    //           visible:
                    //               controller.watchListCopy.value.isNotEmpty,
                    //           child: Padding(
                    //             padding: const EdgeInsets.only(top: 10.0),
                    //             child: Column(
                    //               children: recentVideo(
                    //                 controller.watchListCopy.value,
                    //                 context,
                    //               ),
                    //             ),
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    : GridView.count(
                        crossAxisCount: 2,
                        children: recentVideo(
                          controller.watchListCopy.value,
                          context,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  recentVideo(List<WatchListModel> value, BuildContext context) {
    List<Widget> videoWidget = List.empty(growable: true);
    for (var element in value) {
      videoWidget.add(
        InkWell(
          onTap: () {
            Get.to(
              VideoWatchScreen(
                title: "${element.prName!} | ${element.prTopic!}",
                url: element.prUrl!,
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xffEED39D),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 8, right: 8, top: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        ClipRRect(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.0),
                              image: DecorationImage(
                                // image: CachedNetworkImageProvider(
                                //     YoutubePlayer.getThumbnail(
                                //         videoId: YoutubePlayer.convertUrlToId(
                                //                 element.prUrl!) ??
                                //             '')),
                                image: CachedNetworkImageProvider(""),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        const Visibility(
                          visible: true,
                          child: Icon(
                            Icons.play_circle_outline,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  element.prChapter != null && element.prChapter != ''
                      ? RSText(
                          element.prChapter ?? "",
                          style: TStyle.f10_B.style,
                          maxLine: 1,
                        )
                      : const SizedBox.shrink(),
                  element.prTopic != null && element.prTopic != ''
                      ? RSText(element.prTopic ?? "", style: TStyle.f10_B.style)
                      : const SizedBox.shrink(),
                  RSText(element.prBook!, style: TStyle.f10_S.style),
                  RSText(
                    element.prCategory ?? "",
                    style: TStyle.f10_B.style,
                    maxLine: 5,
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return videoWidget;
  }
}
