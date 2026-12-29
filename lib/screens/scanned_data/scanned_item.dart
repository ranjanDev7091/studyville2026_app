import 'package:cached_network_image/cached_network_image.dart';
import 'package:studyville/widget/rs_t_i_b.dart';
import 'package:flutter/material.dart';

import '../../widget/styles/rs_style.dart';
import '../my_watch_list/controller_watchlist.dart';
import '../my_watch_list/watch_list_model.dart';

class ScannedItem extends StatelessWidget {
  final WatchListModel post;
  final int index;
  final WatchListController controller;
  final int isSelectedPosition;

  const ScannedItem({
    super.key,
    required this.post,
    required this.index,
    required this.controller,
    required this.isSelectedPosition,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        //DecorationImage
        // border: Border.all(
        //   color: Colors.red.shade100,
        //   width: 1,
        // ), //Border.all
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.red.shade50,
            offset: const Offset(
              0.5,
              0.5,
            ), //Offset
            blurRadius: 5.0,
            spreadRadius: 1.0,
          ), //BoxShadow
          const BoxShadow(
            color: Colors.white,
            offset: Offset(0.0, 0.0),
            blurRadius: 0.0,
            spreadRadius: 0.0,
          ), //BoxShadow
        ],
      ),
      child: Row(
        children: [
          SizedBox(
              height: 150,
              width: 150,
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
                            image: CachedNetworkImageProvider(/*
                                YoutubePlayer.getThumbnail(
                                    videoId: YoutubePlayer.convertUrlToId(
                                        post.prUrl!) ??
                                        '')*/""),
                            fit: BoxFit.cover,
                          ),
                        ),
                      )),
                  const Visibility(
                    visible: true,
                    child: Icon(
                      Icons.play_circle_outline,
                      color: Colors.white,
                      size: 35,
                    ),
                  )
                ],
              )),
          const SizedBox(width: 5),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.only(
                top: 12,
                right: 12,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RSText(
                    post.prTopic!,
                    style: TStyle.f10_B.style,
                  ),
                  const SizedBox(height: 8),
                  RSText(
                    post.prBook!,
                    style: TStyle.f10_S.style,
                    maxLine: 5,
                  ),
                  const SizedBox(height: 8),
                  RSText(
                    post.prCategory!,
                    style: TStyle.f10_B.style,
                    maxLine: 5,
                  ),
                  const SizedBox(height: 8),
                  // CBTTextNew(
                  //   "Class " + post.prClass!.prName!,
                  //   style: TStyle.f10_S.styleWith(
                  //     fontFamily: AppFontsNeo.leagueBold,
                  //   ),
                  //   maxLine: 5,
                  // ),
                  // Container(
                  //   alignment: Alignment.centerRight,
                  //   child: ElevatedButton(
                  //       onPressed: () {
                  //         Get.to(() => NuggetsScreen(currentIndex:isSelectedPosition));
                  //         // gotoYoutubePlayer(
                  //         //     videourl: post.image,
                  //         //     appBarName: post.title,
                  //         //     description: topicModel!.prDescription!);
                  //       },
                  //       style: MethodUtils.raisedButtonStyle(
                  //           materialPrimaryColor),
                  //       child: DxTextWhite(
                  //         "View More",
                  //         mBold: true,
                  //       )),
                  // ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
