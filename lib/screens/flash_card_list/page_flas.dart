import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:folding_cell/folding_cell/widget.dart';
import 'package:get/get.dart';
// import 'package:audioplayers/audioplayers.dart';
import 'package:page_flip/page_flip.dart';
import 'package:swipable_stack/swipable_stack.dart';

import '../../constant/rs_c.dart';
import '../../constant/rs_im.dart';
import '../../constant/rs_u.dart';
import '../../widget/rs_app_bar.dart';
import '../../widget/rs_t_i_b.dart';
import '../../widget/styles/rs_style.dart';
import 'bottom_buttons_row.dart';
import 'card_overlay.dart';
import 'controller_flas.dart';
import 'flash_card_list_model.dart';

class FlashPage extends StatelessWidget {
  late List<PrFlashCardDatum> flashCardsList;
  late String title;

  FlashPage({super.key, required this.flashCardsList, this.title = ""});

  @override
  Widget build(BuildContext context) {
    Get.put(FlashController());
    return FlashPageState(flashCardsList: flashCardsList, title: title);
    // return CbtFlipBook(flashCardsList: flashCardsList, title: title);
  }
}

class FlashPageState extends GetView<FlashController> {
  String title;
  late List<PrFlashCardDatum> flashCardsList;

  // late List<CarouselController> cr=List.empty(growable: true);
  // late CarouselController cr = CarouselController();

  FlashPageState({super.key, required this.flashCardsList, this.title = ""});

  @override
  Widget build(BuildContext context) {
    controller.getDeviceInfo();
    controller.flashCount.value = 1;
    controller.subjectListCopy.value = flashCardsList;
    controller.subjectList.value = flashCardsList;

    return Obx(() => Scaffold(
          appBar: CbtAppBar(
            title: title, onBackData: () { Get.back(); },
          ),
          body: Center(
            child: Container(
              child: Column(
                children: [
                  Expanded(child: homeBody(context)),
                ],
              ),
            ),
          ),
        ));
  }

  Widget homeBody(BuildContext context) {
    return Container(
        child: GetPlatform.isWeb||GetPlatform.isDesktop||GetPlatform.isWindows || controller.isTv.value
            ? _web(context)
            : _mobile(
                context,
              ));
  }

  Widget _web(BuildContext context) {
    return Stack(children: [
      Row(
        children: [
          // SizedBox(width: 10,),
          Expanded(
            child: Stack(
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width / 2,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: SwipableStack(
                            // dragStartDuration: Duration(milliseconds: 800),
                            detectableSwipeDirections: const {
                              SwipeDirection.right,
                              SwipeDirection.left,
                            },
                            controller: controller.cSwip,
                            stackClipBehaviour: Clip.none,
                            onSwipeCompleted: (index, direction) {
                              // _controller.next(swipeDirection: direction);
                              // _controller1.next(swipeDirection: direction);
                              if (kDebugMode) {
                                print('$index, $direction');
                              }
                            },
                            horizontalSwipeThreshold: 0.8,
                            verticalSwipeThreshold: 0.8,
                            builder: (context, properties) {
                              final itemIndex = properties.index %
                                  controller.subjectList.length;

                              return Stack(
                                children: [
                                  ClipRRect(
                                    child: CachedNetworkImage(
                                      imageUrl: RSUrls.cbtBaseUrl(controller
                                          .subjectList
                                          .value[itemIndex == 0
                                              ? 0
                                              : controller.leftPos.value]
                                          .prImgPath!),
                                      imageBuilder: (context, imageProvider) =>
                                          Container(
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                            image: imageProvider,
                                            fit: BoxFit.fill,
                                            // colorFilter:
                                            //     ColorFilter.mode(Colors.red.shade50, BlendMode.colorBurn),
                                          ),
                                        ),
                                      ),
                                      fit: BoxFit.fitHeight,
                                      placeholder: (context, url) =>
                                          const Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                      errorWidget: (context, url, error) =>
                                          Image.asset(
                                        fit: BoxFit.fitHeight,
                                        RSIMethod.cbtLogo,
                                        // width: 35,
                                      ),

//        fit: widget.imageHeight > 0 ? BoxFit.cover : BoxFit.fitWidth,
                                    ),
                                  ),
                                  // more custom overlay possible than with overlayBuilder
                                  if (properties.stackIndex == 0 &&
                                      properties.direction != null)
                                    CardOverlay(
                                      swipeProgress: properties.swipeProgress,
                                      direction: properties.direction!,
                                    )
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Icon(Icons.comment),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Icon(Icons.bookmark_border),
                    ),
                  ],
                )
              ],
            ),
          ),
          Container(
            width: 10,
            color: Colors.blue,
          ),
          Expanded(
            child: Stack(
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width / 2,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: SwipableStack(
                            // dragStartDuration: Duration(milliseconds: 800),
                            detectableSwipeDirections: const {
                              SwipeDirection.right,
                              SwipeDirection.left,
                            },
                            controller: controller.cSwip1,
                            stackClipBehaviour: Clip.none,
                            onSwipeCompleted: (index, direction) {
                              // _controller.next(swipeDirection: direction);
                              // _controller1.next(swipeDirection: direction);
                              // playAudio();
                              if (kDebugMode) {
                                print('$index, $direction');
                              }
                            },
                            horizontalSwipeThreshold: 0.8,
                            verticalSwipeThreshold: 0.8,
                            builder: (context, properties) {
                              final itemIndex = properties.index %
                                  controller.subjectList.length;

                              return Stack(
                                children: [
                                  ClipRRect(
                                    child: CachedNetworkImage(
                                      imageUrl: RSUrls.baseUrl(controller
                                          .subjectList
                                          .value[itemIndex == 0
                                              ? 1
                                              : controller.rightPos.value]
                                          .prImgPath!),
                                      imageBuilder: (context, imageProvider) =>
                                          Container(
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                            image: imageProvider,
                                            fit: BoxFit.fill,
                                            // colorFilter:
                                            //     ColorFilter.mode(Colors.red.shade50, BlendMode.colorBurn),
                                          ),
                                        ),
                                      ),
                                      fit: BoxFit.fitHeight,
                                      placeholder: (context, url) =>
                                          const Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                      errorWidget: (context, url, error) =>
                                          Image.asset(
                                        fit: BoxFit.fitHeight,
                                        RSIMethod.cbtLogo,
                                        // width: 35,
                                      ),

//        fit: widget.imageHeight > 0 ? BoxFit.cover : BoxFit.fitWidth,
                                    ),
                                  ),
                                  // more custom overlay possible than with overlayBuilder
                                  if (properties.stackIndex == 0 &&
                                      properties.direction != null)
                                    CardOverlay(
                                      swipeProgress: properties.swipeProgress,
                                      direction: properties.direction!,
                                    )
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Icon(Icons.comment),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Icon(Icons.bookmark_border),
                    ),
                  ],
                )
              ],
            ),
          ),
          // SizedBox(width: 10,),
        ],
      ),
      BottomButtonsRow(
        onSwipe: (direction) {
          playAudio();

          if (direction == SwipeDirection.right) {
            controller.leftPos.value -= 2;
            controller.rightPos.value -= 2;
          } else {
            controller.leftPos.value += 2;
            controller.rightPos.value += 2;
          }

          controller.cSwip.next(swipeDirection: direction);
          controller.cSwip1.next(swipeDirection: direction);
        },
        onRewindTap: controller.cSwip1.rewind,
        canRewind: controller.cSwip1.canRewind,
        isLeft: controller.leftPos.value > 0,
        isRight: controller.leftPos.value < controller.subjectList.length,
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: ShakeWidget(
          child: TextButton(
              child: Card(
                color: Colors.red,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: RSText(
                    // "Previous",
                    "Back",
                    style: TStyle.f16_B.styleWith(color: Colors.white),
                  ),
                ),
              ),
              onPressed: () => {Get.back()}),
        ),
      )
    ]);
  }

  Widget _mobile(BuildContext context) {

    return Stack(children: [
      Row(
        children: [
          Expanded(
            child: Stack(
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: SwipableStack(
                            // dragStartDuration: Duration(milliseconds: 800),
                            detectableSwipeDirections: const {
                              SwipeDirection.right,
                              SwipeDirection.left,
                            },
                            controller: controller.cSwip1,
                            stackClipBehaviour: Clip.none,
                            onSwipeCompleted: (index, direction) {
                              if (kDebugMode) {
                                print('$index, $direction');
                              }
                            },
                            horizontalSwipeThreshold: 0.8,
                            verticalSwipeThreshold: 0.8,
                            builder: (context, properties) {
                              final itemIndex = properties.index %
                                  controller.subjectList.length;

                              return Stack(
                                children: [
                                  ClipRRect(
                                    child: CachedNetworkImage(
                                      imageUrl: RSUrls.baseUrl(controller
                                          .subjectList
                                          .value[itemIndex == 0
                                              ? 1
                                              : controller.rightPos.value]
                                          .prImgPath!),
                                      imageBuilder: (context, imageProvider) =>
                                          Container(
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                            image: imageProvider,
                                            fit: BoxFit.fill,
                                            // colorFilter:
                                            //     ColorFilter.mode(Colors.red.shade50, BlendMode.colorBurn),
                                          ),
                                        ),
                                      ),
                                      fit: BoxFit.fitHeight,
                                      placeholder: (context, url) =>
                                          const Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                      errorWidget: (context, url, error) =>
                                          Image.asset(
                                        fit: BoxFit.fitHeight,
                                        RSIMethod.cbtLogo,
                                        // width: 35,
                                      ),

                                    ),
                                  ),
                                  // more custom overlay possible than with overlayBuilder
                                  if (properties.stackIndex == 0 &&
                                      properties.direction != null)
                                    CardOverlay(
                                      swipeProgress: properties.swipeProgress,
                                      direction: properties.direction!,
                                    )
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // SizedBox(width: 10,),
        ],
      ),

      BottomButtonsRow(
        onSwipe: (direction) {
          playAudio();
          if (direction == SwipeDirection.right) {
            controller.leftPos.value -= 2;
            controller.rightPos.value -= 2;
          } else {
            controller.leftPos.value += 2;
            controller.rightPos.value += 2;
          }

          controller.cSwip.next(swipeDirection: direction);
          controller.cSwip1.next(swipeDirection: direction);
        },
        onRewindTap: controller.cSwip1.rewind,
        canRewind: controller.cSwip1.canRewind,
        isLeft: controller.leftPos.value > 0,
        isRight: controller.leftPos.value < controller.subjectList.length,
      )
    ]);
  }



  playAudio() {
    // AudioPlayer().play(AssetSource('audio/psge_flip_m.mp3'));
  }
}

class CbtFlipBook extends GetView<FlashController> {
  final _foldingCellKey = GlobalKey<SimpleFoldingCellState>();
  late List<PrFlashCardDatum> flashCardsList;
  String title;

  final _controller = GlobalKey<PageFlipWidgetState>();

  CbtFlipBook({super.key, required this.flashCardsList, this.title = ""});

  @override
  Widget build(BuildContext context) {
    controller.setUserDetails(flashCardsList.first);
    return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: CbtAppBar(title: title, actionButtons: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8.0),
            child: InkWell(
              onTap: () {
                Get.bottomSheet(Container(
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(40.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            child: RSIText(
                              hintText: "Add Remark",
                              valueText: controller.remarkMessage.text,
                              controller: controller.remarkMessage,
                              borderRadius: 5,
                              keyboardType: TextInputType.text,
                              autofocus: false,
                              // height: 200,
                              maxLines: 50,
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(1000)
                              ],
                              // prefixIcon: const Icon(
                              //   Icons.message,
                              //   color: CodebrightColor.cbtPrimarColor,
                              // ),
                            ),
                          ),
                        ),
                        InkWell(
                            onTap: () {
                              controller.addComment(
                                  pagenumber:
                                      _controller.currentState!.pageNumber);
                            },
                            child: const Icon(
                              Icons.send,
                              color: Colors.green,
                            ))
                      ],
                    ),
                  ),
                ));
              },
              child: const Icon(
                Icons.message,
                color: Colors.black,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8.0),
            child: InkWell(
              onTap: () {
                Get.bottomSheet(Container(
                  color: Colors.black.withOpacity(0.5),
                  child: ListView.builder(
                      itemCount: controller.flashTracker.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            _controller.currentState!.goToPage(
                                controller.flashTracker[index].pageNummber);
                          },
                          child: ListTile(
                              title: RSText(
                            controller.flashTracker.value[index].chapterName,
                            style: TStyle.f16_B.styleWith(color: Colors.white),
                          )),
                        );
                      }),
                ));
              },
              child: const Icon(
                Icons.list,
                color: Colors.black,
              ),
            ),
          ),
        ], onBackData: () { Get.back(); },),
        bottomSheet: Container(
          height: 40,
          color: RSColor.primary,
          child: Row(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                flex: 1,
                child: TextButton(
                    onPressed: () {
                      controller.isChanged.value = true;
                      controller.next.value -= 1;
                      controller.prev.value -= 1;

                      _controller.currentState!
                          .goToPage(_controller.currentState!.pageNumber - 1);
                      // _controller.currentState!.previousPage();
                      controller.playAudio();
                      controller.isChanged.value = false;
                      // _foldingCellKey.currentState?.toggleFold();
                    },
                    child: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.white,
                    )),
              ),
              Expanded(
                  flex: 3,
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12.0, vertical: 3),
                          child: Container(
                            color: Colors.white,
                            height: 35,
                            width: 40,
                            child: TextFormField(
                              decoration: const InputDecoration(
                                  fillColor: Colors.white,
                                  focusColor: Colors.black),
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return _controller.currentState!.pageNumber
                                      .toString();
                                }
                                return null;
                              },
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: RSText(
                          flashCardsList.length.toString(),
                          style: TStyle.f16_B.styleWith(
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Card(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          color: Colors.white,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 0.0, vertical: 0.0),
                            child: Center(
                              child: RSText(
                                "GO",
                                style: TStyle.f16_B.styleWith(
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  )),
              Expanded(
                flex: 1,
                child: TextButton(
                    onPressed: () {
                      controller.isChanged.value = true;
                      // controller.next.value += 1;
                      // controller.prev.value += 1;

                      // _foldingCellKey.currentState?.toggleFold();
                      _controller.currentState!
                          .goToPage(_controller.currentState!.pageNumber + 1);
                      //
                      // _controller.currentState!.nextPage();
                      controller.playAudio();
                      controller.isChanged.value = false;
                    },
                    child: const RotatedBox(
                        quarterTurns: 2,
                        child: Icon(
                          Icons.arrow_back_ios_rounded,
                          color: Colors.white,
                        ))),
              ),
              Expanded(
                flex: 1,
                child: TextButton(
                    onPressed: () {
                      Get.bottomSheet(Container(
                        color: Colors.black.withOpacity(0.5),
                        child: ListView.builder(
                            itemCount:
                                controller.chapterVideo.value.data!.length,
                            itemBuilder: (context, index) {
                              return InkWell(
                                onTap: () {
                                  _controller.currentState!.goToPage(controller
                                      .chapterVideo
                                      .value
                                      .data![index]
                                      .prPageNo!);

                                  Get.back();
                                },
                                child: ListTile(
                                    title: RSText(
                                  controller
                                      .chapterVideo.value.data![index].prName!,
                                  style: TStyle.f16_B
                                      .styleWith(color: Colors.white),
                                )),
                              );
                            }),
                      ));
                    },
                    child: const Icon(
                      Icons.filter_list_alt,
                      color: Colors.white,
                    )),
              ),
            ],
          ),
        ),

        body: Obx(
            () => controller.isChanged.value ? getWidgets() : getWidgets()));

  }

  Widget _buildFrontWidget(int prev) {
    return RotatedBox(
      quarterTurns: 3,
      child: Container(
        width: MediaQuery.of(Get.context!).size.width / 2,
        color: const Color(0xFFffcd3c),
        alignment: Alignment.center,
        child: Stack(
          children: <Widget>[
            prev == -1
                ? const SizedBox()
                : Image.network(
                    RSUrls.cbtBaseUrl(flashCardsList[prev].prImgPath!),
                    fit: BoxFit.fill,
                  )
          ],
        ),
      ),
    );
  }

  Widget _buildInnerWidget(int next) {
    return RotatedBox(
      quarterTurns: 3,
      child: Container(
        width: MediaQuery.of(Get.context!).size.width / 2,
        color: const Color(0xFFecf2f9),
        padding: const EdgeInsets.only(top: 10),
        child: Stack(
          children: [
            Image.network(
              RSUrls.cbtBaseUrl(flashCardsList[next].prImgPath!),
              fit: BoxFit.fill,
            )
          ],
        ),
      ),
    );
  }

  getWidgets() {
    return PageFlipWidget(
      key: _controller,
      backgroundColor: Colors.white,
      duration: const Duration(milliseconds: 800),
      // isRightSwipe: true,
      lastPage: Container(
          color: Colors.white, child: const Center(child: Text('Last Page!'))),
      children: <Widget>[
        for (var i = 0; i < flashCardsList.length; i++)
          // Image.network(ApiUrls.cbtBaseUrl(flashCardsList[i].prImgPath!)),

          CachedNetworkImage(
            imageUrl: RSUrls.cbtBaseUrl(flashCardsList[i].prImgPath!),
            fit: BoxFit.contain,
            placeholder: (context, url) => const Padding(
              padding: EdgeInsets.all(20.0),
              child: SizedBox(
                  height: 30, width: 30, child: CircularProgressIndicator()),
            ),
            errorWidget: (context, url, error) => const Icon(Icons.error),
          )
      ],
    );
  }
}
