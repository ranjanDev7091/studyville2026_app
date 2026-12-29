import 'package:cached_network_image/cached_network_image.dart';
import 'package:cached_video_player_plus/cached_video_player_plus.dart';
import 'package:chewie/chewie.dart';
import 'package:studyville/constant/rs_u.dart';
import 'package:studyville/screens/scanned_data/scanned_controller.dart';
import 'package:studyville/utils/rs_l_t_s_am.dart';
import 'package:studyville/widget/rs_t_i_b.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pod_player/pod_player.dart';
import '../../../../app_route/app_pages.dart';
import '../../constant/rs_app_bar.dart';
import '../../constant/rs_c.dart';
import '../../constant/rs_im.dart';
import '../../model/rs_books_model.dart';
import '../../utils/rs_s_s.dart';
import '../../utils/video_proxy_io.dart';
import '../../widget/styles/rs_style.dart';
import '../application_tg/application_tg_activity.dart';
import 'books_click_event_binding.dart';
import 'books_click_event_controller.dart';
import 'books_click_event_item.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cached_video_player_plus/cached_video_player_plus.dart';
import 'package:chewie/chewie.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:chewie/chewie.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import '../../constant/rs_c.dart';
import '../../constant/rs_u.dart';
import '../../utils/video_proxy_stub.dart'
if (dart.library.io) '../../utils/video_proxy_io.dart' hide LocalVideoProxy;
import '../../widget/rs_t_i_b.dart';
import '../../widget/styles/rs_style.dart';
import 'books_click_event_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pod_player/pod_player.dart';
import '../../../../app_route/app_pages.dart';
import '../../constant/rs_app_bar.dart';
import '../../constant/rs_c.dart';
import '../../model/rs_books_model.dart';
import '../../utils/rs_s_s.dart';
import '../../widget/styles/rs_style.dart';
import '../application_tg/application_tg_activity.dart';
import 'books_click_event_binding.dart';
import 'books_click_event_controller.dart';
import 'books_click_event_item.dart';

class BookClickEvent extends StatefulWidget {
  final BooksData booksData;

  const BookClickEvent(this.booksData, {super.key});

  @override
  State<BookClickEvent> createState() => _BookClickEventState();
}

class _BookClickEventState extends State<BookClickEvent> {
  //final controller = Get.find<BookClickEventController>();

  final controller = Get.find<BookClickEventController>();

  bool isApiLoaded = false;
  @override
  void dispose() {
    if (Get.isRegistered<BookClickEventController>()) {
      Get.delete<BookClickEventController>(force: true);
    }
    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      controller.isLoading.value = true;
      await controller.loadDesignation(widget.booksData, context);
    });
  }

  //@override
  // Widget build(BuildContext context) {
  //
  //   return Obx(
  //     () => controller.isLoading.value
  //         ? Scaffold(
  //             backgroundColor: RSColor.primary,
  //             appBar: AppBar(
  //               toolbarHeight: 80,
  //               automaticallyImplyLeading: false,
  //               backgroundColor: RSColor.primary,
  //               title: Row(
  //                 children: [
  //                   GestureDetector(
  //                     onTap: () => Get.back(),
  //                     child: Container(
  //                       height: 46,
  //                       width: 85,
  //                       decoration: BoxDecoration(
  //                         borderRadius: BorderRadius.circular(12.5),
  //                         color: RSColor.light,
  //                       ),
  //                       child: Row(
  //                         mainAxisAlignment: MainAxisAlignment.center,
  //                         children: [
  //                           Icon(
  //                             Icons.arrow_back_ios,
  //                             color: RSColor.dark,
  //                             size: 24,
  //                           ),
  //                           RSText(
  //                             'Back',
  //                             style: TStyle.f14_B.styleWith(
  //                               color: RSColor.dark,
  //                               fontWeight: FontWeight.w700,
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                   ),
  //                   const Spacer(),
  //                 ],
  //               ),
  //             ),
  //             body: Center(
  //               child: SizedBox(
  //                 child: Image.asset(
  //                   "assets/images/digi_loader.gif",
  //                   height: 200,
  //                   width: 200,
  //                 ),
  //               ),
  //             ),
  //           )
  //         : getScaffWidget(context),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Stack(
        children: [
          getScaffWidget(context),

          if (controller.isLoading.value)
            Container(
              color: Colors.black.withOpacity(.15),
              child: Center(
                child: CircularProgressIndicator(color: RSColor.primary),
              ),
            ),
        ],
      ),
    );
  }

  subjectImage(BuildContext context, String image) {
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: CachedNetworkImage(
          imageUrl: image.contains("http") ? image : RSUrls.cbtBaseUrl(image),
          fit: BoxFit.fill,
          placeholder: (context, url) =>
              Center(child: CircularProgressIndicator(color: RSColor.primary)),
          errorWidget: (context, url, error) =>
              const Center(child: Icon(Icons.error, color: Colors.red)),
        ),
      ),
    );
  }

  Widget departmentList() {
    return Obx(
      () => Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20.0),
              child: Container(
                child: GridView.builder(
                  scrollDirection: Axis.vertical,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: ReoSparkSize.getWeb() ? 4 : 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.95,
                  ),
                  itemCount: controller.desDataList.length,
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GestureDetector(
                      onTap: () => {
                        controller.onUpdateListClick(index, isView: true),
                        // controller.onReady()
                      },
                      child: Obx(
                        () => SizedBox(
                          child: VisionItem(
                            isEdit: false,
                            post: controller.desDataList.value[index],
                            controller: controller,
                            index: index,
                            isSelectedPosition:
                                controller.isSelectedPosition.value,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  getScaffWidget(BuildContext context) {
    final booksData = widget.booksData;
    final bookImage = booksData.prURL ?? "";

    return Scaffold(
      backgroundColor: Color(0xffF5F1E8),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [RSColor.primary, Color(0xffD69A1E)],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(25),
                  bottomRight: Radius.circular(25),
                ),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Container(
                      height: 45,
                      width: 45,
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Icon(Icons.arrow_back, color: Colors.white),
                    ),
                  ),
                  SizedBox(width: 15),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40),
                    child: RSText(
                      "Book Details ✨",
                      style: TStyle.f20_B.styleWith(
                        color: RSColor.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(.06),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: CachedNetworkImage(
                              imageUrl: bookImage.contains("http")
                                  ? bookImage
                                  : RSUrls.cbtBaseUrl(bookImage),
                              height: 150,
                              width: 130,
                              fit: BoxFit.cover,
                              placeholder: (_, __) => Center(
                                child: CircularProgressIndicator(
                                  color: RSColor.primary,
                                  strokeWidth: 2,
                                ),
                              ),
                              errorWidget: (_, __, ___) =>
                                  const Icon(Icons.broken_image, size: 45),
                            ),
                          ),

                          const SizedBox(width: 15),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 15,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xffFFD93D),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: RSText(
                                    controller
                                            .vcbTechModel
                                            .value
                                            ?.prClass
                                            ?.prName ??
                                        "",
                                    style: TStyle.f12_B.styleWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 15),

                                RSText(
                                  booksData.prName ?? "",
                                  maxLine: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TStyle.f20_B.styleWith(
                                    fontWeight: FontWeight.w900,
                                    color: Colors.black,
                                  ),
                                ),

                                const SizedBox(height: 10),

                                RSText(
                                  controller
                                          .vcbTechModel
                                          .value
                                          ?.prcategory
                                          ?.prName ??
                                      "",
                                  maxLine: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TStyle.f14_B.styleWith(
                                    color: RSColor.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    InkWell(
                      onTap: () async {
                        await controller.addFav();
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        height: 50,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [RSColor.primary, const Color(0xffD69A1E)],
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              controller.cbtCommonModel?.prIsFav == true
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: controller.cbtCommonModel?.prIsFav == true
                                  ? Colors.red
                                  : Colors.white,
                              size: 22,
                            ),

                            const SizedBox(width: 8),

                            RSText(
                              controller.cbtCommonModel?.prIsFav == true
                                  ? "Remove Favourite"
                                  : "Add to Favourite",
                              style: TStyle.f14_B.styleWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    RSText(
                      "Learning Resources 🚀",
                      style: TStyle.f22_R.styleWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 5),

                    RSText("Choose your adventure and start learning!"),
                    SizedBox(height: 25),

                    // GridView.builder(
                    //   shrinkWrap: true,
                    //   physics: const NeverScrollableScrollPhysics(),
                    //   itemCount: controller.desDataList.length,
                    //   gridDelegate:
                    //       const SliverGridDelegateWithFixedCrossAxisCount(
                    //         crossAxisCount: 2,
                    //         crossAxisSpacing: 15,
                    //         mainAxisSpacing: 15,
                    //         childAspectRatio: 1.15,
                    //       ),
                    //   itemBuilder: (_, index) {
                    //     final item = controller.desDataList[index];
                    //
                    //     final colors = [
                    //       Color(0xffF5A623),
                    //       Color(0xffE0A11A),
                    //       Color(0xffF8C34A),
                    //       Color(0xffD69A1E),
                    //     ];
                    //
                    //     final icons = [
                    //       Icons.movie_creation_rounded,
                    //       Icons.menu_book_rounded,
                    //       Icons.edit_note_rounded,
                    //       Icons.gps_fixed_rounded,
                    //     ];
                    //
                    //     final color = colors[index % colors.length];
                    //     final icon = icons[index % icons.length];
                    //
                    //     final animate =
                    //         item.title == "Watch Video" ||
                    //         item.title == "Flip Book";
                    //
                    //     final bool enabled = item.enabled ?? false;
                    //
                    //     return Stack(
                    //       children: [
                    //         InkWell(
                    //           onTap: () {
                    //             if (!enabled) return;
                    //
                    //             controller.onUpdateListClick(
                    //               index,
                    //               isView: true,
                    //             );
                    //           },
                    //
                    //           borderRadius: BorderRadius.circular(25),
                    //
                    //           child: AnimatedOpacity(
                    //             duration: const Duration(milliseconds: 300),
                    //
                    //             opacity: enabled ? 1 : .55,
                    //
                    //             child: Container(
                    //               decoration: BoxDecoration(
                    //                 color: Colors.white,
                    //
                    //                 borderRadius: BorderRadius.circular(25),
                    //
                    //                 border: Border.all(
                    //                   color: enabled
                    //                       ? color
                    //                       : Colors.grey.shade300,
                    //
                    //                   width: 4,
                    //                 ),
                    //
                    //                 boxShadow: [
                    //                   BoxShadow(
                    //                     color: enabled
                    //                         ? color.withOpacity(.12)
                    //                         : Colors.black.withOpacity(.04),
                    //
                    //                     blurRadius: 12,
                    //                     offset: const Offset(0, 4),
                    //                   ),
                    //                 ],
                    //               ),
                    //
                    //               child: Center(
                    //                 child: AnimatedBuilder(
                    //                   animation: controller.animation,
                    //
                    //                   builder: (_, child) {
                    //                     return Transform.translate(
                    //                       offset: animate && enabled
                    //                           ? Offset(
                    //                               0,
                    //                               controller.animation.value,
                    //                             )
                    //                           : Offset.zero,
                    //
                    //                       child: child,
                    //                     );
                    //                   },
                    //
                    //                   child: Column(
                    //                     mainAxisAlignment:
                    //                         MainAxisAlignment.center,
                    //
                    //                     children: [
                    //                       Container(
                    //                         height: 65,
                    //                         width: 65,
                    //
                    //                         decoration: BoxDecoration(
                    //                           color: enabled
                    //                               ? color.withOpacity(.12)
                    //                               : Colors.grey.shade200,
                    //
                    //                           borderRadius:
                    //                               BorderRadius.circular(22),
                    //                         ),
                    //
                    //                         child: Icon(
                    //                           icon,
                    //
                    //                           size: 34,
                    //
                    //                           color: enabled
                    //                               ? color
                    //                               : Colors.grey,
                    //                         ),
                    //                       ),
                    //
                    //                       const SizedBox(height: 14),
                    //
                    //                       RSText(
                    //                         item.title ?? "",
                    //
                    //                         textAlign: TextAlign.center,
                    //
                    //                         style: TextStyle(
                    //                           color: enabled
                    //                               ? color
                    //                               : Colors.grey,
                    //
                    //                           fontWeight: FontWeight.w800,
                    //
                    //                           fontSize: 15,
                    //                         ),
                    //                       ),
                    //
                    //                       if ((item.subtitle ?? "").isNotEmpty)
                    //                         Padding(
                    //                           padding: const EdgeInsets.only(
                    //                             top: 5,
                    //                           ),
                    //
                    //                           child: RSText(
                    //                             item.subtitle ?? "",
                    //
                    //                             style: TextStyle(
                    //                               fontSize: 11,
                    //
                    //                               color: enabled
                    //                                   ? Colors.black54
                    //                                   : Colors.grey,
                    //                             ),
                    //                           ),
                    //                         ),
                    //                     ],
                    //                   ),
                    //                 ),
                    //               ),
                    //             ),
                    //           ),
                    //         ),
                    //
                    //         if (!enabled)
                    //           Positioned(
                    //             top: 10,
                    //             right: 10,
                    //
                    //             child: Container(
                    //               padding: const EdgeInsets.symmetric(
                    //                 horizontal: 10,
                    //                 vertical: 6,
                    //               ),
                    //
                    //               decoration: BoxDecoration(
                    //                 color: const Color(0xffFFE8A3),
                    //
                    //                 borderRadius: BorderRadius.circular(20),
                    //               ),
                    //
                    //               child: Row(
                    //                 children: [
                    //                   const Icon(
                    //                     Icons.lock_clock,
                    //                     size: 12,
                    //                     color: Colors.black87,
                    //                   ),
                    //
                    //                   const SizedBox(width: 4),
                    //
                    //                   RSText(
                    //                     "COMING SOON",
                    //
                    //                     style: TStyle.f8_B.styleWith(
                    //                       fontWeight: FontWeight.w700,
                    //                       color: RSColor.cbtBlack,
                    //                     ),
                    //                   ),
                    //                 ],
                    //               ),
                    //             ),
                    //           ),
                    //       ],
                    //     );
                    //   },
                    // ),

                    _learningResourcesSection(),

                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _learningResourcesSection() {
    final colors = [
      const Color(0xffF5A623),
      const Color(0xffE0A11A),
      const Color(0xffF8C34A),
      const Color(0xffD69A1E),
    ];

    final icons = [
      Icons.movie_creation_rounded,
      Icons.menu_book_rounded,
      Icons.edit_note_rounded,
      Icons.gps_fixed_rounded,
    ];

    if (controller.isAdviserAiEnabled && controller.desDataList.isNotEmpty) {
      return _aiSplitResourcesLayout(colors, icons);
    }

    return _defaultResourcesGrid(colors, icons);
  }

  Widget _defaultResourcesGrid(List<Color> colors, List<IconData> icons) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: controller.desDataList.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        childAspectRatio: 1.15,
      ),
      itemBuilder: (_, index) {
        final item = controller.desDataList[index];
        final color = colors[index % colors.length];
        final icon = icons[index % icons.length];
        final animate =
            item.title == "Watch Video" || item.title == "Flip Book";
        final bool enabled = item.enabled ?? false;

        return Stack(
          children: [
            InkWell(
              onTap: () {
                if (!enabled) return;
                controller.onUpdateListClick(index, isView: true);
              },
              borderRadius: BorderRadius.circular(25),
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 300),
                opacity: enabled ? 1 : .55,
                child: Container(
                  decoration: BoxDecoration(
                    color: RSColor.white,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: enabled ? color : Colors.grey.shade300,
                      width: 4,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: enabled
                            ? color.withOpacity(.12)
                            : Colors.black.withOpacity(.04),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: AnimatedBuilder(
                      animation: controller.animation,
                      builder: (_, child) {
                        return Transform.translate(
                          offset: animate && enabled
                              ? Offset(0, controller.animation.value)
                              : Offset.zero,
                          child: child,
                        );
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 65,
                            width: 65,
                            decoration: BoxDecoration(
                              color: enabled
                                  ? color.withOpacity(.12)
                                  : Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(22),
                            ),
                            child: Icon(
                              icon,
                              size: 34,
                              color: enabled ? color : Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 14),
                          RSText(
                            item.title ?? "",
                            textAlign: TextAlign.center,
                            style: TStyle.f14_B.styleWith(
                              color: enabled ? color : Colors.grey,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          if ((item.subtitle ?? "").isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: RSText(
                                item.subtitle ?? "",
                                style: TStyle.f12_B.styleWith(
                                  color: enabled ? Colors.black54 : Colors.grey,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (!enabled)
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xffFFE8A3),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.lock_clock,
                        size: 12,
                        color: Colors.black87,
                      ),
                      const SizedBox(width: 4),
                      RSText(
                        "COMING SOON",
                        style: TStyle.f8_B.styleWith(
                          fontWeight: FontWeight.w700,
                          color: RSColor.cbtBlack,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _aiSplitResourcesLayout(List<Color> colors, List<IconData> icons) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        /// Left Column: 4 Learning Resource Cards
        Expanded(
          flex: 11,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(controller.desDataList.length, (index) {
              final item = controller.desDataList[index];
              final color = colors[index % colors.length];
              final icon = icons[index % icons.length];
              final bool enabled = item.enabled ?? false;

              return Padding(
                padding: EdgeInsets.only(
                  bottom: index == controller.desDataList.length - 1 ? 0 : 12,
                ),
                child: InkWell(
                  onTap: () {
                    if (!enabled) return;
                    controller.onUpdateListClick(index, isView: true);
                  },
                  borderRadius: BorderRadius.circular(20),
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 300),
                    opacity: enabled ? 1 : .55,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: RSColor.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: enabled ? color : Colors.grey.shade300,
                          width: 2.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: enabled
                                ? color.withOpacity(.14)
                                : Colors.black.withOpacity(.04),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            height: 44,
                            width: 44,
                            decoration: BoxDecoration(
                              color: enabled
                                  ? color.withOpacity(.14)
                                  : Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(
                              icon,
                              size: 24,
                              color: enabled ? color : Colors.grey,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                RSText(
                                  item.title ?? "",
                                  maxLine: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TStyle.f14_B.styleWith(
                                    color: enabled ? color : Colors.grey,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                if ((item.subtitle ?? "").isNotEmpty)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2),
                                    child: RSText(
                                      item.subtitle ?? "",
                                      maxLine: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TStyle.f8_B.styleWith(
                                        color: enabled
                                            ? Colors.black54
                                            : Colors.grey,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                if (!enabled)
                                  Container(
                                    margin: const EdgeInsets.only(top: 4),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 7,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xffFFE8A3),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: RSText(
                                      "COMING SOON",
                                      style: TStyle.f8_B.styleWith(
                                        color: RSColor.cbtBlack,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),

        const SizedBox(width: 12),

        /// Right Column: Vertically Centered Exact-Fit AI Advisor Image
        Expanded(
          flex: 10,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: AnimatedBuilder(
              animation: controller.animation,
              builder: (_, child) {
                final double progress = (controller.animation.value + 8) / 16;
                final double scale = 1.0 + (progress * 0.025);
                final double dy = controller.animation.value * 0.55;

                return Transform.translate(
                  offset: Offset(0, dy),
                  child: Transform.scale(
                    scale: scale,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: RSColor.cboPrimaryLight
                              .withOpacity(0.35 + (progress * 0.35)),
                          width: 2.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: RSColor.primary
                                .withOpacity(0.18 + (progress * 0.14)),
                            blurRadius: 14 + (progress * 6),
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: child,
                    ),
                  ),
                );
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(19.5),
                child: Stack(
                  children: [
                    Image.asset(
                      RSIMethod.advisor_ai,
                      width: double.infinity,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => SizedBox(
                        height: 180,
                        child: Center(
                          child: Icon(
                            Icons.smart_toy_rounded,
                            size: 48,
                            color: RSColor.primary,
                          ),
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: Material(
                        color: RSColor.transparent,
                        child: InkWell(
                          onTap: () => controller.onAiAdvisorTap(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }


}

class ScanAgainPage extends GetView<ScannedController> {
  ScanAgainPage({super.key});
  final RxList<BooksData> animationBooks = <BooksData>[].obs;
  final RxBool animationLoading = false.obs;

  Future<void> loadAnimationBooks(BuildContext context) async {
    animationLoading.value = true;
    animationBooks.clear();

    final sourceList = List<BooksData>.from(controller.watchList);

    print("ANIMATION SOURCE LENGTH => ${sourceList.length}");

    for (final book in sourceList) {
      print("CHECK VIDEO BOOK => ${book.prName}");
      print("CHECK VIDEO BOOK ID => ${book.prID} / ${book.prBookId}");

      if (Get.isRegistered<BookClickEventController>()) {
        Get.delete<BookClickEventController>(force: true);
      }

      await Future.delayed(const Duration(milliseconds: 80));

      final tempController = Get.put(BookClickEventController());

      await tempController.loadDesignation(book, context);

      final videos = tempController.vcbTechModel.value?.prVideoData ?? [];

      // print("VIDEO FOUND => ${videos.length}");

      if (videos.isNotEmpty) {
        animationBooks.add(book);
      }

      Get.delete<BookClickEventController>(force: true);
    }

    animationLoading.value = false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const studyvilleAppBar(showAccount: true),
      backgroundColor: const Color(0xffF3F4FF),
      floatingActionButton: floatingSwitch(controller, context),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            if (controller.isSelectedPosition.value == 0) {
              await controller.loadFavouriteBooks();
            } else {
              await controller.loadRecentBooks();
            }
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RSText(
                  "M A G I C   T O O L B A R  🎨",
                  style: TStyle.f14_S.styleWith(
                    color: RSColor.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 25),

                Row(
                  children: [
                    Expanded(
                      child: _toolCard(
                        title: "Magic Scan",
                        icon: Icons.qr_code_scanner_rounded,
                        iconColor: const Color(0xffE0A11A),
                        onTap: () async {
                          final res = await Get.toNamed(Routes.MAGIC_SCANNER);
                          if (res != null && res != "-1") {
                            await controller.loadSubject();
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 10),

                    Expanded(
                      child: _toolCard(
                        title: "Manual Select",
                        icon: Icons.edit_note,
                        iconColor: const Color(0xffF2B233), // Light Gold
                        onTap: () => Get.toNamed(Routes.MANUAL_SELECT),
                      ),
                    ),
                    const SizedBox(width: 10),

                    Expanded(
                      child: _toolCard(
                        title: "All Content",
                        icon: Icons.description_outlined,
                        iconColor: const Color(0xffD69A1E), // Dark Gold
                        onTap: () => Get.to(() => AllContentView()),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                Obx(
                  () => Row(
                    children: [
                      Expanded(
                        child: _toggleCard(
                          "💗 My Favorites",
                          controller.isSelectedPosition.value == 0,
                          onTap: () async {
                            controller.isSelectedPosition.value = 0;
                            await controller.loadFavouriteBooks();
                          },
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: _toggleCard(
                          "🕒 Recently Read",
                          controller.isSelectedPosition.value == 1,
                          onTap: () async {
                            controller.isSelectedPosition.value = 1;
                            await controller.loadRecentBooks();
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                Obx(() {
                  if (controller.isLoading.value) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 40),
                        child: CircularProgressIndicator(
                          color: RSColor.primary,
                        ),
                      ),
                    );
                  }

                  final list = controller.watchList;

                  if (list.isEmpty) {
                    return SizedBox(
                      height: Get.height * 0.45,
                      child: Center(
                        child: RSText(
                          controller.isBookSelected.value
                              ? "No scanned results"
                              : "No video available",
                        ),
                      ),
                    );
                  }

                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: list.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 14,
                          crossAxisSpacing: 14,
                          childAspectRatio: .72,
                        ),
                    itemBuilder: (context, index) {
                      final book = list[index];

                      final imageUrl = controller.isBookSelected.value
                          ? ((book.prURL ?? "").contains("http")
                                ? book.prURL ?? ""
                                : RSUrls.cbtBaseUrl(book.prURL ?? ""))
                          : ((book.prThumbURL ?? "").isNotEmpty
                                ? book.prThumbURL ?? ""
                                : "");

                      return GestureDetector(
                        onTap: () async {
                          if (controller.isBookSelected.value) {
                            if (Get.isRegistered<BookClickEventController>()) {
                              Get.delete<BookClickEventController>(force: true);
                            }

                            await Get.to(
                              () => BookClickEvent(book),
                              binding: BookClickEventBinding(),
                              preventDuplicates: false,
                            );
                          } else {
                            if (Get.isRegistered<BookClickEventController>()) {
                              Get.delete<BookClickEventController>(force: true);
                            }

                            final videoController = Get.put(
                              BookClickEventController(),
                            );

                            videoController.isFavVideo[book.prID ?? 0] =
                                book.prIsFav ?? true;

                            videoController.isFavVideo.refresh();

                            await Get.to(
                              () => VideoPlayerView(
                                title: book.prName ?? "",
                                videos: [
                                  {
                                    "title": book.prName ?? "",
                                    "video": book.prURL ?? "",
                                    "thumb": book.prThumbURL ?? "",
                                    "id": book.prID ?? 0,
                                  },
                                ],
                              ),
                              preventDuplicates: false,
                            );

                            if (Get.isRegistered<BookClickEventController>()) {
                              Get.delete<BookClickEventController>(force: true);
                            }
                          }
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(26),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.deepPurple.withOpacity(.08),
                                blurRadius: 12,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(26),
                                  ),
                                  child: Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      imageUrl.isEmpty
                                          ? Container(
                                              color: const Color(0xffEEEAFE),
                                              child: Icon(
                                                Icons.play_circle_fill_rounded,
                                                color: RSColor.primary,
                                                size: 58,
                                              ),
                                            )
                                          : Image.network(
                                              imageUrl,
                                              width: double.infinity,
                                              fit: BoxFit.cover,
                                            ),

                                      if (!controller.isBookSelected.value)
                                        Center(
                                          child: Container(
                                            height: 58,
                                            width: 58,
                                            decoration: BoxDecoration(
                                              color: Colors.black.withOpacity(
                                                .55,
                                              ),
                                              shape: BoxShape.circle,
                                            ),
                                            child: const Icon(
                                              Icons.play_arrow_rounded,
                                              color: Colors.white,
                                              size: 42,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(12),
                                child: RSText(
                                  book.prName ?? "",
                                  maxLine: 2,
                                  textAlign: TextAlign.center,
                                  style: TStyle.f14_B.styleWith(
                                    fontWeight: FontWeight.w900,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> openAnimationVideo(BooksData book, BuildContext context) async {
    if (Get.isRegistered<BookClickEventController>()) {
      Get.delete<BookClickEventController>(force: true);
    }

    await Future.delayed(const Duration(milliseconds: 100));

    final bookController = Get.put(BookClickEventController());

    await bookController.loadDesignation(book, context);

    final videos = bookController.vcbTechModel.value?.prVideoData ?? [];

    if (videos.isEmpty) {
      RSLTSAM.showSnack(message: "No video available for this book");
      return;
    }

    await Get.to(
      () => VideoPlayerView(
        title: book.prName ?? "",
        videos: videos.map((e) {
          return {
            "title": e.prTitle ?? "",
            "thumb": book.prURL ?? "",
            "video": e.prVideoUrl ?? "",
            "id": e.prID ?? 0,
          };
        }).toList(),
      ),
      preventDuplicates: false,
    );

    if (Get.isRegistered<BookClickEventController>()) {
      Get.delete<BookClickEventController>(force: true);
    }
  }

  Widget floatingSwitch(ScannedController controller, BuildContext context) {
    return Obx(
      () => Container(
        height: 62,
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(35),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.08),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),

        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Books
            GestureDetector(
              onTap: () async {
                controller.isBookSelected.value = true;

                if (controller.isSelectedPosition.value == 0) {
                  await controller.loadFavouriteBooks();
                } else {
                  await controller.loadRecentBooks();
                }
              },

              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),

                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),

                decoration: BoxDecoration(
                  gradient: controller.isBookSelected.value
                      ? LinearGradient(
                          colors: [RSColor.primary, const Color(0xffD69A1E)],
                        )
                      : null,

                  borderRadius: BorderRadius.circular(30),
                ),

                child: Row(
                  children: [
                    Text("📚", style: TextStyle(fontSize: 18)),

                    const SizedBox(width: 8),

                    RSText(
                      "Books",
                      style: TStyle.f14_B.styleWith(
                        color: controller.isBookSelected.value
                            ? RSColor.white
                            : RSColor.colorFromHex(0xff667085.toString()),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(width: 12),

            /// Animation
            GestureDetector(
              onTap: () async {
                controller.isBookSelected.value = false;
                if (controller.isSelectedPosition.value == 0) {
                  await controller.loadFavouriteBooks();
                } else {
                  await controller.loadRecentBooks();
                }
              },

              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),

                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),

                decoration: BoxDecoration(
                  gradient: !controller.isBookSelected.value
                      ? LinearGradient(
                          colors: [RSColor.primary, const Color(0xffD69A1E)],
                        )
                      : null,

                  borderRadius: BorderRadius.circular(30),
                ),

                child: Row(
                  children: [
                    const Text("🍿", style: TextStyle(fontSize: 18)),

                    const SizedBox(width: 8),

                    RSText(
                      "Animations",
                      style: TStyle.f14_B.styleWith(
                        color: !controller.isBookSelected.value
                            ? RSColor.white
                            : RSColor.colorFromHex(0xff667085.toString()),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _toolCard({
  required String title,
  required IconData icon,
  required Color iconColor,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Stack(
      children: [
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 127,
            decoration: BoxDecoration(
              color: RSColor.primary.withOpacity(.25),
              borderRadius: BorderRadius.circular(30),
            ),
          ),
        ),
        Container(
          width: double.infinity,
          height: 120,
          margin: const EdgeInsets.only(bottom: 7),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 55,
                width: 55,
                decoration: BoxDecoration(
                  color: iconColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(icon, color: Colors.white, size: 28),
              ),
              const SizedBox(height: 10),
              RSText(
                title,
                style: TStyle.f14_B.styleWith(
                  fontWeight: FontWeight.w800,
                  color: RSColor.cbtBlack,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _toggleCard(String title, bool selected, {required VoidCallback onTap}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(24),

    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 16),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),

        gradient: selected
            ? LinearGradient(colors: [RSColor.primary, const Color(0xffD69A1E)])
            : null,

        color: selected ? null : Colors.white,

        boxShadow: [
          BoxShadow(color: Colors.deepPurple.withOpacity(.1), blurRadius: 10),
        ],
      ),

      child: Center(
        child: RSText(
          title,

          style: TStyle.f14_B.styleWith(
            fontWeight: FontWeight.w700,

            color: selected ? RSColor.white : const Color(0xff64748B),
          ),
        ),
      ),
    ),
  );
}

// class VideoPlayerView extends StatefulWidget {
//   final String title;
//   final List videos;
//
//   const VideoPlayerView({super.key, required this.title, required this.videos});
//
//   @override
//   State<VideoPlayerView> createState() => _VideoPlayerViewState();
// }
//
// class _VideoPlayerViewState extends State<VideoPlayerView> {
//   VideoPlayerController? videoController;
//   ChewieController? chewieController;
//   final LocalVideoProxy _videoProxy = LocalVideoProxy();
//
//   late final BookClickEventController controller =
//   Get.isRegistered<BookClickEventController>()
//       ? Get.find<BookClickEventController>()
//       : Get.put(BookClickEventController());
//
//   int selectedIndex = 0;
//   bool isLoading = true;
//   String errorMessage = "";
//   int _loadRequestId = 0;
//
//   String _sanitizeVideoUrl(String url) {
//     final trimmed = url.trim();
//     final qIndex = trimmed.indexOf('?');
//     final pathPart = qIndex == -1 ? trimmed : trimmed.substring(0, qIndex);
//     final queryPart = qIndex == -1 ? '' : trimmed.substring(qIndex);
//
//     final encodedPath = pathPart.contains('%')
//         ? pathPart.replaceAll(' ', '%20').replaceAll('#', '%23')
//         : Uri.encodeFull(pathPart).replaceAll('#', '%23');
//
//     return '$encodedPath$queryPart';
//   }
//
//
//
//   @override
//   void initState() {
//     super.initState();
//     loadVideo();
//   }
//
//   Future<void> _disposeControllers() async {
//     try {
//       await chewieController?.pause();
//       chewieController?.dispose();
//     } catch (_) {}
//     chewieController = null;
//
//     try {
//       await videoController?.pause();
//       await videoController?.dispose();
//     } catch (_) {}
//     videoController = null;
//
//     await _videoProxy.dispose();
//   }
//
//   // Future<void> loadVideo() async {
//   //   if (!mounted) return;
//   //   setState(() {
//   //     isLoading = true;
//   //     errorMessage = "";
//   //   });
//   //
//   //   // UI se Chewie unmount hone ke baad hi purana controller dispose karein
//   //   await Future.delayed(const Duration(milliseconds: 50));
//   //   await _disposeControllers();
//   //
//   //   try {
//   //     if (widget.videos.isEmpty) {
//   //       throw Exception("No videos available");
//   //     }
//   //
//   //     final rawUrl =
//   //     (widget.videos[selectedIndex]["video"] ?? "").toString().trim();
//   //     final videoUrl =
//   //     rawUrl.contains("http") ? rawUrl : RSUrls.cbtBaseUrl(rawUrl);
//   //
//   //     if (videoUrl.isEmpty) {
//   //       throw Exception("Video URL is empty");
//   //     }
//   //
//   //     final parsedUri = Uri.parse(Uri.encodeFull(videoUrl));
//   //
//   //     if (kIsWeb) {
//   //       videoController = VideoPlayerController.networkUrl(parsedUri);
//   //       await videoController!.initialize();
//   //     } else {
//   //       try {
//   //         videoController = VideoPlayerController.networkUrl(parsedUri);
//   //         await videoController!.initialize();
//   //       } catch (_) {
//   //         await videoController?.dispose();
//   //         final proxyUri = await _videoProxy.start(parsedUri);
//   //         videoController = VideoPlayerController.networkUrl(proxyUri);
//   //         await videoController!.initialize();
//   //       }
//   //     }
//   //
//   //     final videoId = widget.videos[selectedIndex]["id"] ?? 0;
//   //     controller.saveTrackerAPI(0, videoId);
//   //
//   //     final ratio = videoController!.value.aspectRatio;
//   //
//   //     chewieController = ChewieController(
//   //       videoPlayerController: videoController!,
//   //       autoPlay: true,
//   //       looping: false,
//   //       aspectRatio: ratio > 0 ? ratio : 16 / 9,
//   //       allowFullScreen: true,
//   //       allowMuting: true,
//   //       showControlsOnInitialize: false,
//   //       materialProgressColors: ChewieProgressColors(
//   //         playedColor: const Color(0xff735CFF),
//   //         handleColor: const Color(0xff5A47F4),
//   //         bufferedColor: const Color(0xffDCD5FF),
//   //         backgroundColor: Colors.grey.shade300,
//   //       ),
//   //     );
//   //   } catch (e) {
//   //     debugPrint("VIDEO PLAYER ERROR => $e");
//   //     errorMessage = "Failed to load video. Please try again.";
//   //   } finally {
//   //     if (mounted) {
//   //       setState(() {
//   //         isLoading = false;
//   //       });
//   //     }
//   //   }
//   // }
//
//   Future<void> loadVideo() async {
//     if (!mounted) return;
//     final int requestId = ++_loadRequestId;
//     setState(() {
//       isLoading = true;
//       errorMessage = "";
//     });
//
//     await Future.delayed(const Duration(milliseconds: 50));
//     if (!mounted || requestId != _loadRequestId) return;
//
//     await _disposeControllers();
//     if (!mounted || requestId != _loadRequestId) return;
//
//     try {
//       if (widget.videos.isEmpty) {
//         throw Exception("No videos available");
//       }
//
//       final rawUrl =
//       (widget.videos[selectedIndex]["video"] ?? "").toString().trim();
//       final videoUrl =
//       rawUrl.contains("http") ? rawUrl : RSUrls.cbtBaseUrl(rawUrl);
//
//       if (videoUrl.isEmpty) {
//         throw Exception("Video URL is empty");
//       }
//
//       final parsedUri = Uri.parse(_sanitizeVideoUrl(videoUrl));
//       const headers = {
//         'User-Agent':
//         'Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36',
//         'Accept': '*/*',
//         'Connection': 'keep-alive',
//       };
//
//       if (kIsWeb) {
//         videoController = VideoPlayerController.networkUrl(parsedUri);
//         await videoController!.initialize();
//       } else {
//         try {
//           videoController = VideoPlayerController.networkUrl(
//             parsedUri,
//             httpHeaders: headers,
//           );
//           await videoController!.initialize();
//         } catch (directError) {
//           debugPrint("DIRECT ANDROID ERROR ($parsedUri) => $directError");
//           await videoController?.dispose();
//           videoController = null;
//           if (!mounted || requestId != _loadRequestId) return;
//
//           final proxyUri = await _videoProxy.start(parsedUri);
//           videoController = VideoPlayerController.networkUrl(proxyUri);
//           await videoController!.initialize();
//         }
//       }
//
//       if (!mounted || requestId != _loadRequestId) {
//         await _disposeControllers();
//         return;
//       }
//
//       final videoId = widget.videos[selectedIndex]["id"] ?? 0;
//       controller.saveTrackerAPI(0, videoId);
//
//       final ratio = videoController!.value.aspectRatio;
//
//       chewieController = ChewieController(
//         videoPlayerController: videoController!,
//         autoPlay: true,
//         looping: false,
//         aspectRatio: ratio > 0 ? ratio : 16 / 9,
//         allowFullScreen: true,
//         allowMuting: true,
//         showControlsOnInitialize: false,
//         materialProgressColors: ChewieProgressColors(
//           playedColor: const Color(0xff735CFF),
//           handleColor: const Color(0xff5A47F4),
//           bufferedColor: const Color(0xffDCD5FF),
//           backgroundColor: Colors.grey.shade300,
//         ),
//       );
//     } catch (e) {
//       if (!mounted || requestId != _loadRequestId) return;
//       debugPrint("VIDEO PLAYER ERROR => $e");
//       errorMessage = "Failed to load video. Please try again.";
//     } finally {
//       if (mounted && requestId == _loadRequestId) {
//         setState(() {
//           isLoading = false;
//         });
//       }
//     }
//   }
//
//
//   @override
//   void dispose() {
//     _disposeControllers();
//     super.dispose();
//   }
//
//   String _thumbUrl(dynamic thumb) {
//     final value = (thumb ?? "").toString();
//     if (value.isEmpty) return "";
//     return value.contains("http") ? value : RSUrls.cbtBaseUrl(value);
//   }
//
//   Widget _thumbWidget(dynamic thumb) {
//     final url = _thumbUrl(thumb);
//
//     if (url.isEmpty) {
//       return Container(
//         height: 60,
//         width: 90,
//         decoration: BoxDecoration(
//           color: const Color(0xff735CFF).withOpacity(.12),
//           borderRadius: BorderRadius.circular(15),
//         ),
//         child: const Icon(
//           Icons.play_circle_fill_rounded,
//           color: Color(0xff735CFF),
//           size: 34,
//         ),
//       );
//     }
//
//     return CachedNetworkImage(
//       imageUrl: url,
//       height: 60,
//       width: 90,
//       fit: BoxFit.cover,
//       placeholder: (_, __) => Container(
//         height: 60,
//         width: 90,
//         color: Colors.white,
//         child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
//       ),
//       errorWidget: (_, __, ___) => Container(
//         height: 60,
//         width: 90,
//         color: const Color(0xff735CFF).withOpacity(.12),
//         child: const Icon(Icons.play_circle_fill_rounded),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return PopScope(
//       onPopInvokedWithResult: (didPop, _) async {
//         if (didPop) {
//           await chewieController?.pause();
//           await videoController?.pause();
//         }
//       },
//       child: Scaffold(
//         backgroundColor: const Color(0xffF3F4FF),
//         body: SafeArea(
//           child: Column(
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(20),
//                 decoration: const BoxDecoration(
//                   borderRadius: BorderRadius.only(
//                     bottomLeft: Radius.circular(30),
//                     bottomRight: Radius.circular(30),
//                   ),
//                   gradient: LinearGradient(
//                     colors: [Color(0xff735CFF), Color(0xff5A47F4)],
//                   ),
//                 ),
//                 child: Row(
//                   children: [
//                     GestureDetector(
//                       onTap: () async {
//                         await chewieController?.pause();
//                         await videoController?.pause();
//                         Get.back();
//                       },
//                       child: Container(
//                         height: 45,
//                         width: 45,
//                         decoration: BoxDecoration(
//                           color: Colors.white24,
//                           borderRadius: BorderRadius.circular(15),
//                         ),
//                         child: const Icon(Icons.arrow_back, color: Colors.white),
//                       ),
//                     ),
//                     const SizedBox(width: 15),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           RSText(
//                             widget.title,
//                             maxLine: 2,
//                             overflow: TextOverflow.ellipsis,
//                             style: TStyle.f20_B.styleWith(
//                               color: RSColor.white,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           RSText(
//                             "ANIMATIONS",
//                             style: TStyle.f12_B.styleWith(
//                               color: Colors.yellow,
//                               fontWeight: FontWeight.w800,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//               Container(
//                 height: 220,
//                 margin: const EdgeInsets.only(top: 18, left: 18, right: 18),
//                 padding: const EdgeInsets.all(12),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(35),
//                 ),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(25),
//                   child: isLoading
//                       ? const Center(
//                     child: CircularProgressIndicator(
//                       color: Color(0xff735CFF),
//                     ),
//                   )
//                       : (errorMessage.isNotEmpty || chewieController == null)
//                       ? Center(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Text(
//                           errorMessage.isNotEmpty
//                               ? errorMessage
//                               : "Unable to play video",
//                           textAlign: TextAlign.center,
//                           style: const TextStyle(
//                             color: Colors.black54,
//                             fontSize: 13,
//                           ),
//                         ),
//                         const SizedBox(height: 10),
//                         ElevatedButton.icon(
//                           onPressed: loadVideo,
//                           icon: const Icon(Icons.refresh, size: 18),
//                           label: const Text("Retry"),
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: const Color(0xff735CFF),
//                             foregroundColor: Colors.white,
//                           ),
//                         ),
//                       ],
//                     ),
//                   )
//                       : Chewie(controller: chewieController!),
//                 ),
//               ),
//
//               Expanded(
//                 child: Padding(
//                   padding: const EdgeInsets.only(top: 25, left: 18, right: 18),
//                   child: Column(
//                     children: [
//                       Container(
//                         width: double.infinity,
//                         padding: const EdgeInsets.all(20),
//                         decoration: BoxDecoration(
//                           gradient: const LinearGradient(
//                             begin: Alignment.topLeft,
//                             end: Alignment.bottomRight,
//                             colors: [Colors.white, Color(0xffF6F7FF)],
//                           ),
//                           borderRadius: BorderRadius.circular(30),
//                           border: Border.all(color: Colors.white, width: 2),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(.05),
//                               blurRadius: 15,
//                               offset: const Offset(0, 6),
//                             ),
//                           ],
//                         ),
//                         child: Column(
//                           children: [
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Container(
//                                   padding: const EdgeInsets.symmetric(
//                                     horizontal: 14,
//                                     vertical: 6,
//                                   ),
//                                   decoration: BoxDecoration(
//                                     gradient: const LinearGradient(
//                                       colors: [
//                                         Color(0xff735CFF),
//                                         Color(0xff5A47F4),
//                                       ],
//                                     ),
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                   child: Row(
//                                     children: [
//                                       const Icon(
//                                         Icons.play_circle_fill,
//                                         color: Colors.white,
//                                         size: 18,
//                                       ),
//                                       const SizedBox(width: 6),
//                                       RSText(
//                                         "NOW PLAYING",
//                                         style: TStyle.f12_B.styleWith(
//                                           color: RSColor.white,
//                                           fontWeight: FontWeight.w800,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 InkWell(
//                                   onTap: () {
//                                     final videoId =
//                                         widget.videos[selectedIndex]["id"] ?? 0;
//                                     controller.addVideoFav(videoId);
//                                   },
//                                   child: Container(
//                                     padding: const EdgeInsets.symmetric(
//                                       horizontal: 14,
//                                       vertical: 8,
//                                     ),
//                                     decoration: const BoxDecoration(
//                                       shape: BoxShape.circle,
//                                       gradient: LinearGradient(
//                                         colors: [
//                                           Color(0xffFF8E8E),
//                                           Color(0xffFF6B6B),
//                                         ],
//                                       ),
//                                     ),
//                                     child: Obx(() {
//                                       final videoId =
//                                           widget.videos[selectedIndex]["id"] ??
//                                               0;
//                                       final isFav =
//                                           controller.isFavVideo[videoId] ??
//                                               false;
//                                       return Icon(
//                                         isFav
//                                             ? Icons.favorite
//                                             : Icons.favorite_border_rounded,
//                                         color:
//                                         isFav ? Colors.red : Colors.white,
//                                         size: 18,
//                                       );
//                                     }),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(height: 12),
//                             Container(
//                               width: double.infinity,
//                               padding: const EdgeInsets.symmetric(
//                                 vertical: 8,
//                                 horizontal: 15,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: const Color(0xffECEFF4),
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                               child: RSText(
//                                 widget.videos[selectedIndex]["title"] ?? "",
//                                 textAlign: TextAlign.center,
//                                 maxLine: 2,
//                                 overflow: TextOverflow.ellipsis,
//                                 style: TStyle.f16_B.styleWith(
//                                   fontWeight: FontWeight.w700,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//
//                       const SizedBox(height: 12),
//
//                       Row(
//                         children: [
//                           RSText(
//                             "Animations 🎬",
//                             style: TStyle.f18_B.styleWith(
//                               fontWeight: FontWeight.w900,
//                             ),
//                           ),
//                           const Spacer(),
//                           Container(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 15,
//                               vertical: 6,
//                             ),
//                             decoration: BoxDecoration(
//                               color: const Color(0xff735CFF),
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                             child: RSText(
//                               "${widget.videos.length} Parts",
//                               style: const TextStyle(color: Colors.white),
//                             ),
//                           ),
//                         ],
//                       ),
//
//                       Row(
//                         children: [
//                           RSText(
//                             "Pick Your Next Adventure!",
//                             style: TStyle.f12_B.styleWith(
//                               color: Colors.black.withOpacity(.7),
//                               fontWeight: FontWeight.w800,
//                             ),
//                           ),
//                         ],
//                       ),
//
//                       const SizedBox(height: 12),
//
//                       Expanded(
//                         child: ListView.builder(
//                           padding: const EdgeInsets.only(
//                               left: 18, right: 18, bottom: 20),
//                           itemCount: widget.videos.length,
//                           itemBuilder: (_, index) {
//                             final item = widget.videos[index];
//                             final selected = selectedIndex == index;
//
//                             return InkWell(
//                               onTap: () async {
//                                 if (selectedIndex == index) return;
//                                 selectedIndex = index;
//                                 await loadVideo();
//                               },
//                               borderRadius: BorderRadius.circular(25),
//                               child: Container(
//                                 margin: const EdgeInsets.only(bottom: 10),
//                                 padding: const EdgeInsets.all(8),
//                                 decoration: BoxDecoration(
//                                   color: selected
//                                       ? const Color(0xffE8E2FF)
//                                       : Colors.white,
//                                   borderRadius: BorderRadius.circular(25),
//                                   border: Border.all(
//                                     color: selected
//                                         ? const Color(0xff735CFF)
//                                         : Colors.transparent,
//                                     width: 3,
//                                   ),
//                                 ),
//                                 child: Row(
//                                   children: [
//                                     ClipRRect(
//                                       borderRadius: BorderRadius.circular(15),
//                                       child: _thumbWidget(item["thumb"]),
//                                     ),
//                                     const SizedBox(width: 15),
//                                     Expanded(
//                                       child: RSText(
//                                         item["title"] ?? "",
//                                         maxLine: 2,
//                                         overflow: TextOverflow.ellipsis,
//                                         style: TStyle.f16_B.styleWith(
//                                           fontWeight: FontWeight.w700,
//                                         ),
//                                       ),
//                                     ),
//                                     const SizedBox(width: 10),
//                                     Obx(() {
//                                       final int videoId = item["id"] ?? 0;
//                                       final bool isFav =
//                                           controller.isFavVideo[videoId] ??
//                                               false;
//
//                                       return InkWell(
//                                         onTap: () {
//                                           controller.addVideoFav(videoId);
//                                         },
//                                         borderRadius: BorderRadius.circular(30),
//                                         child: Container(
//                                           padding: const EdgeInsets.all(10),
//                                           decoration: BoxDecoration(
//                                             color: isFav
//                                                 ? Colors.red.withOpacity(.12)
//                                                 : const Color(0xff735CFF)
//                                                 .withOpacity(.10),
//                                             shape: BoxShape.circle,
//                                           ),
//                                           child: Icon(
//                                             isFav
//                                                 ? Icons.favorite
//                                                 : Icons.favorite_border_rounded,
//                                             color: isFav
//                                                 ? Colors.red
//                                                 : const Color(0xff735CFF),
//                                             size: 20,
//                                           ),
//                                         ),
//                                       );
//                                     }),
//                                   ],
//                                 ),
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


class VideoPlayerView extends StatefulWidget {
  final String title;
  final List videos;

  const VideoPlayerView({super.key, required this.title, required this.videos});

  @override
  State<VideoPlayerView> createState() => _VideoPlayerViewState();
}

class _VideoPlayerViewState extends State<VideoPlayerView> {
  VideoPlayerController? videoController;
  ChewieController? chewieController;
  final LocalVideoProxy _videoProxy = LocalVideoProxy();

  late final BookClickEventController controller =
  Get.isRegistered<BookClickEventController>()
      ? Get.find<BookClickEventController>()
      : Get.put(BookClickEventController());

  int selectedIndex = 0;
  bool isLoading = true;
  String errorMessage = "";
  int _loadRequestId = 0;

  String _sanitizeVideoUrl(String url) {
    final trimmed = url.trim();
    final qIndex = trimmed.indexOf('?');
    final pathPart = qIndex == -1 ? trimmed : trimmed.substring(0, qIndex);
    final queryPart = qIndex == -1 ? '' : trimmed.substring(qIndex);

    final encodedPath = pathPart.contains('%')
        ? pathPart.replaceAll(' ', '%20').replaceAll('#', '%23')
        : Uri.encodeFull(pathPart).replaceAll('#', '%23');

    return '$encodedPath$queryPart';
  }

  @override
  void initState() {
    super.initState();
    loadVideo();
  }

  Future<void> _disposeControllers() async {
    try {
      await chewieController?.pause();
      chewieController?.dispose();
    } catch (_) {}
    chewieController = null;

    try {
      await videoController?.pause();
      await videoController?.dispose();
    } catch (_) {}
    videoController = null;

    await _videoProxy.dispose();
  }

  Future<void> loadVideo() async {
    if (!mounted) return;
    final int requestId = ++_loadRequestId;
    setState(() {
      isLoading = true;
      errorMessage = "";
    });

    await Future.delayed(const Duration(milliseconds: 50));
    if (!mounted || requestId != _loadRequestId) return;

    await _disposeControllers();
    if (!mounted || requestId != _loadRequestId) return;

    try {
      if (widget.videos.isEmpty) {
        throw Exception("No videos available");
      }

      final rawUrl =
      (widget.videos[selectedIndex]["video"] ?? "").toString().trim();
      final videoUrl =
      rawUrl.contains("http") ? rawUrl : RSUrls.cbtBaseUrl(rawUrl);

      if (videoUrl.isEmpty) {
        throw Exception("Video URL is empty");
      }

      final parsedUri = Uri.parse(_sanitizeVideoUrl(videoUrl));
      const headers = {
        'User-Agent':
        'Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36',
        'Accept': '*/*',
        'Connection': 'keep-alive',
      };

      if (kIsWeb) {
        videoController = VideoPlayerController.networkUrl(parsedUri);
        await videoController!.initialize();
      } else {
        try {
          videoController = VideoPlayerController.networkUrl(
            parsedUri,
            httpHeaders: headers,
          );
          await videoController!.initialize();
        } catch (directError) {
          debugPrint("DIRECT ANDROID ERROR ($parsedUri) => $directError");
          await videoController?.dispose();
          videoController = null;
          if (!mounted || requestId != _loadRequestId) return;

          final proxyUri = await _videoProxy.start(parsedUri);
          videoController = VideoPlayerController.networkUrl(proxyUri);
          await videoController!.initialize();
        }
      }

      if (!mounted || requestId != _loadRequestId) {
        await _disposeControllers();
        return;
      }

      final videoId = widget.videos[selectedIndex]["id"] ?? 0;
      controller.saveTrackerAPI(0, videoId);

      final ratio = videoController!.value.aspectRatio;

      chewieController = ChewieController(
        videoPlayerController: videoController!,
        autoPlay: true,
        looping: false,
        aspectRatio: ratio > 0 ? ratio : 16 / 9,
        allowFullScreen: true,
        allowMuting: true,
        showControlsOnInitialize: false,
        materialProgressColors: ChewieProgressColors(
          playedColor: RSColor.primary,
          handleColor: RSColor.primarySoft,
          bufferedColor: const Color(0xfff3c972),
          backgroundColor: Colors.grey.shade300,
        ),
      );
    } catch (e) {
      if (!mounted || requestId != _loadRequestId) return;
      debugPrint("VIDEO PLAYER ERROR => $e");
      errorMessage = "Failed to load video. Please try again.";
    } finally {
      if (mounted && requestId == _loadRequestId) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _disposeControllers();
    super.dispose();
  }

  String _thumbUrl(dynamic thumb) {
    final value = (thumb ?? "").toString();
    if (value.isEmpty) return "";
    return value.contains("http") ? value : RSUrls.cbtBaseUrl(value);
  }

  Widget _thumbWidget(dynamic thumb) {
    final url = _thumbUrl(thumb);

    if (url.isEmpty) {
      return Container(
        height: 60,
        width: 90,
        decoration: BoxDecoration(
          color: RSColor.primary.withOpacity(.12),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Icon(
          Icons.play_circle_fill_rounded,
          color: RSColor.primary,
          size: 34,
        ),
      );
    }

    return CachedNetworkImage(
      imageUrl: url,
      height: 60,
      width: 90,
      fit: BoxFit.cover,
      placeholder: (_, __) => Container(
        height: 60,
        width: 90,
        color: Colors.white,
        child: Center(
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: RSColor.primary,
          ),
        ),
      ),
      errorWidget: (_, __, ___) => Container(
        height: 60,
        width: 90,
        color: RSColor.primary.withOpacity(.12),
        child: Icon(
          Icons.play_circle_fill_rounded,
          color: RSColor.primary,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) {
          await chewieController?.pause();
          await videoController?.pause();
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xffF5F1E8),
        body: SafeArea(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                  gradient: LinearGradient(
                    colors: [RSColor.cboPrimaryLight, RSColor.primary],
                  ),
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () async {
                        await chewieController?.pause();
                        await videoController?.pause();
                        Get.back();
                      },
                      child: Container(
                        height: 45,
                        width: 45,
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Icon(Icons.arrow_back, color: Colors.white),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RSText(
                            widget.title,
                            maxLine: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TStyle.f20_B.styleWith(
                              color: RSColor.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          RSText(
                            "ANIMATIONS",
                            style: TStyle.f12_B.styleWith(
                              color: const Color(0xffFFF4CC),
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                height: 220,
                margin: const EdgeInsets.only(top: 18, left: 18, right: 18),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(35),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: isLoading
                      ? Center(
                    child: CircularProgressIndicator(
                      color: RSColor.primary,
                    ),
                  )
                      : (errorMessage.isNotEmpty || chewieController == null)
                      ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          errorMessage.isNotEmpty
                              ? errorMessage
                              : "Unable to play video",
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.black54,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton.icon(
                          onPressed: loadVideo,
                          icon: const Icon(Icons.refresh, size: 18),
                          label: const Text("Retry"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: RSColor.primary,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  )
                      : Chewie(controller: chewieController!),
                ),
              ),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 25, left: 18, right: 18),
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Colors.white, Color(0xffFAF6EE)],
                          ),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.white, width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(.05),
                              blurRadius: 15,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        RSColor.cboPrimaryLight,
                                        RSColor.primary,
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.play_circle_fill,
                                        color: Colors.white,
                                        size: 18,
                                      ),
                                      const SizedBox(width: 6),
                                      RSText(
                                        "NOW PLAYING",
                                        style: TStyle.f12_B.styleWith(
                                          color: RSColor.white,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                InkWell(
                                  onTap: () {
                                    final videoId =
                                        widget.videos[selectedIndex]["id"] ?? 0;
                                    controller.addVideoFav(videoId);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 8,
                                    ),
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: LinearGradient(
                                        colors: [
                                          Color(0xffFF8E8E),
                                          Color(0xffFF6B6B),
                                        ],
                                      ),
                                    ),
                                    child: Obx(() {
                                      final videoId =
                                          widget.videos[selectedIndex]["id"] ??
                                              0;
                                      final isFav =
                                          controller.isFavVideo[videoId] ??
                                              false;
                                      return Icon(
                                        isFav
                                            ? Icons.favorite
                                            : Icons.favorite_border_rounded,
                                        color:
                                        isFav ? Colors.red : Colors.white,
                                        size: 18,
                                      );
                                    }),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                vertical: 8,
                                horizontal: 15,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xffF5F1E8),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: RSText(
                                widget.videos[selectedIndex]["title"] ?? "",
                                textAlign: TextAlign.center,
                                maxLine: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TStyle.f16_B.styleWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      Row(
                        children: [
                          RSText(
                            "Animations 🎬",
                            style: TStyle.f18_B.styleWith(
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: RSColor.primary,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: RSText(
                              "${widget.videos.length} Parts",
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),

                      Row(
                        children: [
                          RSText(
                            "Pick Your Next Adventure!",
                            style: TStyle.f12_B.styleWith(
                              color: Colors.black.withOpacity(.7),
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.only(
                              left: 18, right: 18, bottom: 20),
                          itemCount: widget.videos.length,
                          itemBuilder: (_, index) {
                            final item = widget.videos[index];
                            final selected = selectedIndex == index;

                            return InkWell(
                              onTap: () async {
                                if (selectedIndex == index) return;
                                selectedIndex = index;
                                await loadVideo();
                              },
                              borderRadius: BorderRadius.circular(25),
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: selected
                                      ? const Color(0xffFFF4D6)
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(25),
                                  border: Border.all(
                                    color: selected
                                        ? RSColor.primary
                                        : Colors.transparent,
                                    width: 3,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(15),
                                      child: _thumbWidget(item["thumb"]),
                                    ),
                                    const SizedBox(width: 15),
                                    Expanded(
                                      child: RSText(
                                        item["title"] ?? "",
                                        maxLine: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TStyle.f16_B.styleWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Obx(() {
                                      final int videoId = item["id"] ?? 0;
                                      final bool isFav =
                                          controller.isFavVideo[videoId] ??
                                              false;

                                      return InkWell(
                                        onTap: () {
                                          controller.addVideoFav(videoId);
                                        },
                                        borderRadius: BorderRadius.circular(30),
                                        child: Container(
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            color: isFav
                                                ? Colors.red.withOpacity(.12)
                                                : RSColor.primary
                                                .withOpacity(.12),
                                            shape: BoxShape.circle,
                                          ),
                                          child: Icon(
                                            isFav
                                                ? Icons.favorite
                                                : Icons.favorite_border_rounded,
                                            color: isFav
                                                ? Colors.red
                                                : RSColor.primary,
                                            size: 20,
                                          ),
                                        ),
                                      );
                                    }),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class WatchVideoSingle extends StatefulWidget {
  String title;
  String url;

  WatchVideoSingle({this.title = "", this.url = ""});

  @override
  State<WatchVideoSingle> createState() => WatchVideoSingleState();
}

class WatchVideoSingleState extends State<WatchVideoSingle> {
  late final CachedVideoPlayerPlus _player;

  void seekBy(Duration offset) {
    _player.controller.seekTo(_player.controller.value.position + offset);
  }

  @override
  void initState() {
    super.initState();
    _player = CachedVideoPlayerPlus.networkUrl(
      Uri.parse(widget.url),
      invalidateCacheIfOlderThan: const Duration(minutes: 69),
    );

    _player.initialize().then((value) async {
      _player.controller.play();
      if (mounted) setState(() {});
    });
  }

  // @override
  // void initState() {
  //   super.initState();
  //   _player = CachedVideoPlayerPlus.networkUrl(
  //     Uri.parse(
  //       widget.url,
  //       // 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
  //     ),
  //     invalidateCacheIfOlderThan: const Duration(minutes: 69),
  //   );
  //   _player.initialize().then((value) async {
  //     await _player.controller.setLooping(true);
  //     _player.controller.play();
  //     if (mounted) setState(() {});
  //   });
  // }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RSColor.primary, // Background color
      appBar: AppBar(
        toolbarHeight: 80,
        automaticallyImplyLeading: false,
        backgroundColor: RSColor.primary,
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Container(
                height: 46,
                width: 85,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.5),
                  color: RSColor.light,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.arrow_back_ios, color: RSColor.dark, size: 24),
                    RSText(
                      'Back',
                      style: TStyle.f14_B.styleWith(
                        color: RSColor.dark,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            InkWell(
              onTap: () => {
                // Get.to(ReportView())
              },
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6.25),
                  color: RSColor.light,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    RSText(
                      " " + widget.title,
                      style: TStyle.f12_B.styleWith(
                        color: RSColor.dark,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 16, bottom: 16, left: 16),
        child: Column(
          children: [
            Container(
              height: 600,
              width: Get.size.width,
              decoration: BoxDecoration(
                color: RSColor.light,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
              ),
              child: _player.isInitialized
                  ? AspectRatio(
                      aspectRatio: _player.controller.value.aspectRatio,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Expanded(child: VideoPlayer(_player.controller)),
                          SizedBox(height: 4),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24.0,
                            ),
                            child: VideoProgressIndicator(
                              _player.controller,
                              allowScrubbing: true,
                              padding: EdgeInsets.zero,
                            ),
                          ),
                          SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.first_page),
                                onPressed: () {
                                  _player.controller.seekTo(Duration.zero);
                                },
                                tooltip:
                                    'Back to the beginning (no DeLorean needed)',
                              ),
                              IconButton(
                                icon: const Icon(Icons.replay_10),
                                onPressed: () {
                                  seekBy(const Duration(seconds: -10));
                                },
                                tooltip:
                                    'Rewind 10 seconds (for when you blinked)',
                              ),
                              IconButton(
                                icon: Icon(
                                  _player.controller.value.isPlaying
                                      ? Icons.pause
                                      : Icons.play_arrow,
                                ),
                                onPressed: () {
                                  if (_player.controller.value.isPlaying) {
                                    _player.controller.pause();
                                  } else {
                                    _player.controller.play();
                                  }
                                },
                                tooltip: _player.controller.value.isPlaying
                                    ? 'Pause (give the bunny a break)'
                                    : 'Play (let the bunny run!)',
                              ),
                              IconButton(
                                icon: const Icon(Icons.forward_10),
                                onPressed: () {
                                  seekBy(const Duration(seconds: 10));
                                },
                                tooltip:
                                    'Forward 10 seconds (time travel, but only forward)',
                              ),
                              IconButton(
                                icon: const Icon(Icons.last_page),
                                onPressed: () {
                                  _player.controller.seekTo(
                                    _player.controller.value.duration,
                                  );
                                },
                                tooltip: 'To the end (spoiler alert!)',
                              ),
                              SizedBox(width: 10),
                              IconButton(
                                icon: Icon(
                                  _player.controller.value.volume > 0
                                      ? Icons.volume_up
                                      : Icons.volume_off,
                                ),
                                onPressed: () {
                                  if (_player.controller.value.volume > 0) {
                                    _player.controller.setVolume(0);
                                  } else {
                                    _player.controller.setVolume(1);
                                  }
                                },
                                tooltip: _player.controller.value.volume > 0
                                    ? 'Mute (shhh...)'
                                    : 'Unmute (let the bunny speak!)',
                              ),

                              SizedBox(width: 10),
                            ],
                          ),
                        ],
                      ),
                    )
                  // : Image.asset("assets/images/digi_loader.gif"),
                  : Center(
                      child: CircularProgressIndicator(color: RSColor.primary),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
