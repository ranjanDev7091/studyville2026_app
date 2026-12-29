import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/platform/platform.dart';
import 'package:octo_image/octo_image.dart';

import '../../constant/rs_c.dart';
import '../../model/book_click_e_model.dart';
import '../../widget/rs_t_i_b.dart';
import 'books_click_event_controller.dart';

class VisionItem extends StatelessWidget {
  final BookClickEventModelItem post;
  final bool isEdit;
  final int index;
  final int isSelectedPosition;
  final BookClickEventController controller;

  const VisionItem(
      {super.key,
      required this.post,
      required this.isEdit,
      required this.index,
      required this.isSelectedPosition,
      required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
        alignment: Alignment.center,
        transformAlignment: AlignmentDirectional.topCenter,
        decoration: BoxDecoration(
          color:RSColor.primary,
          borderRadius: BorderRadius.circular(15),

        ),
        child: Stack(children: [
          Positioned(
              left: 0,
              top: 0,
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset("assets/images/ellipse_img9.png"))),
          Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0.0, vertical: 0),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                        flex: 5,
                        child: "" == "j"
                            ? GetPlatform.isWeb ||
                                    GetPlatform.isDesktop ||
                                    GetPlatform.isWindows
                                ? OctoImage(
                                    image: NetworkImage(post.image),
                                    progressIndicatorBuilder:
                                        (context, progress) {
                                      double? value;
                                      var expectedBytes =
                                          progress?.expectedTotalBytes;
                                      if (progress != null &&
                                          expectedBytes != null) {
                                        value = progress.cumulativeBytesLoaded /
                                            expectedBytes;
                                      }
                                      return CircularProgressIndicator(
                                          value: value);
                                    },
                                    errorBuilder:
                                        (context, error, stacktrace) =>
                                            const Icon(Icons.error),
                                  )
                                : ClipRect(
                                    child: CachedNetworkImage(
                                      imageUrl: post.image,
                                      placeholder: (context, url) => Center(
                                        child: GetPlatform.isIOS
                                            ? const CupertinoActivityIndicator()
                                            : const CircularProgressIndicator(),
                                      ),
                                      errorWidget: (context, url, error) =>
                                          const Icon(Icons.error),
                                      fit: BoxFit.fitHeight,
                                      //        fit: widget.imageHeight > 0 ? BoxFit.cover : BoxFit.fitWidth,
                                    ),
                                  )
                            : ClipRect(
                                child: Align(
                                    alignment: Alignment.topLeft,
                                    child: Image.asset(post.image,
                                        height: 126.14, width: 119)))),
                    Expanded(
                        flex: 4,
                        child: Padding(
                            padding: const EdgeInsets.only(bottom: 6, right: 8),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  RSText(
                                    post.title,
                                    maxLine: 2,
                                    textAlign: TextAlign.right,
                                    style:  TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w900,
                                        color: RSColor.white,
                                        height: 1),
                                    // style: TStyle.f16_B.styleWith(
                                    //     color: post.selected ? Colors.white : Colors.black,
                                    //     fontFamily: AppFontsNeo.leagueBold),
                                  ),
                                  post.subtitle != null
                                      ? RSText(
                                          post.subtitle!,
                                          style:  TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.w900,
                                              color: RSColor.white,
                                              height: 1),
                                        )
                                      : const SizedBox.shrink()
                                ])))
                  ]))
        ]));
  }
}
