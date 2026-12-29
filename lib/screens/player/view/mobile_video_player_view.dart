// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:chewie/chewie.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../../constant/rs_c.dart';
// import '../../../constant/rs_u.dart';
// import '../../../widget/rs_t_i_b.dart';
// import '../../../widget/styles/rs_style.dart';
// import '../controller/mobile_video_player_controller.dart';
//
//
// class MobileVideoPlayerView extends GetView<MobileVideoPlayerController> {
//   const MobileVideoPlayerView({super.key});
//
//   String _thumbUrl(dynamic thumb) {
//     final value = (thumb ?? "").toString();
//     if (value.isEmpty) return "";
//     return value.contains("http") ? value : RSUrls.cbtBaseUrl(value);
//   }
//
//   Widget _thumbWidget(dynamic thumb) {
//     final url = _thumbUrl(thumb);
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
//           await controller.pauseVideo();
//         }
//       },
//       child: Scaffold(
//         backgroundColor: const Color(0xffF3F4FF),
//         body: SafeArea(
//           child: Column(
//             children: [
//               // Header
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
//                         await controller.pauseVideo();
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
//                             controller.pageTitle,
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
//               // Video Player Container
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
//                   child: Obx(() {
//                     if (controller.isLoading.value) {
//                       return const Center(
//                         child: CircularProgressIndicator(
//                           color: Color(0xff735CFF),
//                         ),
//                       );
//                     }
//
//                     if (controller.errorMessage.value.isNotEmpty ||
//                         !controller.isVideoReady.value ||
//                         controller.chewieController == null) {
//                       return Center(
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text(
//                               controller.errorMessage.value.isNotEmpty
//                                   ? controller.errorMessage.value
//                                   : "Unable to play video",
//                               textAlign: TextAlign.center,
//                               style: const TextStyle(
//                                 color: Colors.black54,
//                                 fontSize: 13,
//                               ),
//                             ),
//                             const SizedBox(height: 10),
//                             ElevatedButton.icon(
//                               onPressed: () => controller
//                                   .loadVideo(controller.selectedIndex.value),
//                               icon: const Icon(Icons.refresh, size: 18),
//                               label: const Text("Retry"),
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: const Color(0xff735CFF),
//                                 foregroundColor: Colors.white,
//                               ),
//                             ),
//                           ],
//                         ),
//                       );
//                     }
//
//                     return Chewie(controller: controller.chewieController!);
//                   }),
//                 ),
//               ),
//
//               // Now Playing & Playlist
//               Expanded(
//                 child: Padding(
//                   padding: const EdgeInsets.only(top: 20, left: 18, right: 18),
//                   child: Column(
//                     children: [
//                       // Now Playing Box
//                       Container(
//                         width: double.infinity,
//                         padding: const EdgeInsets.all(18),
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
//                                 Obx(() {
//                                   final idx = controller.selectedIndex.value;
//                                   final videoId = controller.videos[idx]["id"] ?? 0;
//                                   final isFav =
//                                       controller.isFavVideo[videoId] ?? false;
//
//                                   return InkWell(
//                                     onTap: () => controller.toggleFav(videoId),
//                                     child: Container(
//                                       padding: const EdgeInsets.all(10),
//                                       decoration: const BoxDecoration(
//                                         shape: BoxShape.circle,
//                                         gradient: LinearGradient(
//                                           colors: [
//                                             Color(0xffFF8E8E),
//                                             Color(0xffFF6B6B),
//                                           ],
//                                         ),
//                                       ),
//                                       child: Icon(
//                                         isFav
//                                             ? Icons.favorite
//                                             : Icons.favorite_border_rounded,
//                                         color: isFav ? Colors.red : Colors.white,
//                                         size: 18,
//                                       ),
//                                     ),
//                                   );
//                                 }),
//                               ],
//                             ),
//                             const SizedBox(height: 12),
//                             Obx(() {
//                               final idx = controller.selectedIndex.value;
//                               return Container(
//                                 width: double.infinity,
//                                 padding: const EdgeInsets.symmetric(
//                                   vertical: 8,
//                                   horizontal: 15,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: const Color(0xffECEFF4),
//                                   borderRadius: BorderRadius.circular(10),
//                                 ),
//                                 child: RSText(
//                                   controller.videos[idx]["title"] ?? "",
//                                   textAlign: TextAlign.center,
//                                   maxLine: 2,
//                                   overflow: TextOverflow.ellipsis,
//                                   style: TStyle.f16_B.styleWith(
//                                     fontWeight: FontWeight.w700,
//                                   ),
//                                 ),
//                               );
//                             }),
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
//                               "${controller.videos.length} Parts",
//                               style: const TextStyle(color: Colors.white),
//                             ),
//                           ),
//                         ],
//                       ),
//
//                       const SizedBox(height: 10),
//
//                       // Playlist List
//                       Expanded(
//                         child: ListView.builder(
//                           padding: const EdgeInsets.only(bottom: 20),
//                           itemCount: controller.videos.length,
//                           itemBuilder: (_, index) {
//                             final item = controller.videos[index];
//                             return Obx(() {
//                               final selected =
//                                   controller.selectedIndex.value == index;
//                               final int videoId = item["id"] ?? 0;
//                               final bool isFav =
//                                   controller.isFavVideo[videoId] ?? false;
//
//                               return InkWell(
//                                 onTap: () {
//                                   if (selected) return;
//                                   controller.loadVideo(index);
//                                 },
//                                 borderRadius: BorderRadius.circular(25),
//                                 child: Container(
//                                   margin: const EdgeInsets.only(bottom: 10),
//                                   padding: const EdgeInsets.all(8),
//                                   decoration: BoxDecoration(
//                                     color: selected
//                                         ? const Color(0xffE8E2FF)
//                                         : Colors.white,
//                                     borderRadius: BorderRadius.circular(25),
//                                     border: Border.all(
//                                       color: selected
//                                           ? const Color(0xff735CFF)
//                                           : Colors.transparent,
//                                       width: 3,
//                                     ),
//                                   ),
//                                   child: Row(
//                                     children: [
//                                       ClipRRect(
//                                         borderRadius: BorderRadius.circular(15),
//                                         child: _thumbWidget(item["thumb"]),
//                                       ),
//                                       const SizedBox(width: 15),
//                                       Expanded(
//                                         child: RSText(
//                                           item["title"] ?? "",
//                                           maxLine: 2,
//                                           overflow: TextOverflow.ellipsis,
//                                           style: TStyle.f16_B.styleWith(
//                                             fontWeight: FontWeight.w700,
//                                           ),
//                                         ),
//                                       ),
//                                       const SizedBox(width: 10),
//                                       InkWell(
//                                         onTap: () =>
//                                             controller.toggleFav(videoId),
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
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               );
//                             });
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

import 'package:cached_network_image/cached_network_image.dart';
import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../constant/rs_c.dart';
import '../../../constant/rs_u.dart';
import '../../../widget/rs_t_i_b.dart';
import '../../../widget/styles/rs_style.dart';
import '../controller/mobile_video_player_controller.dart';

class MobileVideoPlayerView extends GetView<MobileVideoPlayerController> {
  const MobileVideoPlayerView({super.key});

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
          color: RSColor.light,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Icon(
          Icons.play_circle_fill_rounded,
          color: RSColor.dark,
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
            color: RSColor.dark,
          ),
        ),
      ),
      errorWidget: (_, __, ___) => Container(
        height: 60,
        width: 90,
        color: RSColor.light,
        child: Icon(
          Icons.play_circle_fill_rounded,
          color: RSColor.dark,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) {
          await controller.pauseVideo();
        }
      },
      child: Scaffold(
        backgroundColor: RSColor.light,
        body: SafeArea(
          child: Column(
            children: [
              // Header (matches HomeView RSColor.primary + RSColor.light/dark)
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
                        await controller.pauseVideo();
                        Get.back();
                      },
                      child: Container(
                        height: 45,
                        width: 45,
                        decoration: BoxDecoration(
                          color: RSColor.light,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Icon(Icons.arrow_back, color: RSColor.dark),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RSText(
                            controller.pageTitle,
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
                              color: RSColor.dark,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Video Player Container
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
                  child: Obx(() {
                    if (controller.isLoading.value) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: RSColor.dark,
                        ),
                      );
                    }

                    if (controller.errorMessage.value.isNotEmpty ||
                        !controller.isVideoReady.value ||
                        controller.chewieController == null) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              controller.errorMessage.value.isNotEmpty
                                  ? controller.errorMessage.value
                                  : "Unable to play video",
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.black54,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 10),
                            ElevatedButton.icon(
                              onPressed: () => controller
                                  .loadVideo(controller.selectedIndex.value),
                              icon: const Icon(Icons.refresh, size: 18),
                              label: const Text("Retry"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: RSColor.dark,
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    return Chewie(controller: controller.chewieController!);
                  }),
                ),
              ),

              // Now Playing & Playlist
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 20, left: 18, right: 18),
                  child: Column(
                    children: [
                      // Now Playing Box
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Colors.white,
                              RSColor.light.withOpacity(.35),
                            ],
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
                                      colors: [RSColor.dark, RSColor.medieum],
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
                                Obx(() {
                                  final idx = controller.selectedIndex.value;
                                  final videoId =
                                      controller.videos[idx]["id"] ?? 0;
                                  final isFav =
                                      controller.isFavVideo[videoId] ?? false;

                                  return InkWell(
                                    onTap: () => controller.toggleFav(videoId),
                                    child: Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        gradient: LinearGradient(
                                          colors: [
                                            Color(0xffFF8E8E),
                                            Color(0xffFF6B6B),
                                          ],
                                        ),
                                      ),
                                      child: Icon(
                                        isFav
                                            ? Icons.favorite
                                            : Icons.favorite_border_rounded,
                                        color:
                                        isFav ? Colors.red : Colors.white,
                                        size: 18,
                                      ),
                                    ),
                                  );
                                }),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Obx(() {
                              final idx = controller.selectedIndex.value;
                              return Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                  horizontal: 15,
                                ),
                                decoration: BoxDecoration(
                                  color: RSColor.light.withOpacity(.6),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: RSText(
                                  controller.videos[idx]["title"] ?? "",
                                  textAlign: TextAlign.center,
                                  maxLine: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TStyle.f16_B.styleWith(
                                    color: RSColor.dark,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              );
                            }),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      Row(
                        children: [
                          RSText(
                            "Animations 🎬",
                            style: TStyle.f18_B.styleWith(
                              color: RSColor.dark,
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
                              color: RSColor.dark,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: RSText(
                              "${controller.videos.length} Parts",
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // Playlist List
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.only(bottom: 20),
                          itemCount: controller.videos.length,
                          itemBuilder: (_, index) {
                            final item = controller.videos[index];
                            return Obx(() {
                              final selected =
                                  controller.selectedIndex.value == index;
                              final int videoId = item["id"] ?? 0;
                              final bool isFav =
                                  controller.isFavVideo[videoId] ?? false;

                              return InkWell(
                                onTap: () {
                                  if (selected) return;
                                  controller.loadVideo(index);
                                },
                                borderRadius: BorderRadius.circular(25),
                                child: Container(
                                  margin: const EdgeInsets.only(bottom: 10),
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: selected
                                        ? const Color(0xffFFF5DC)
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
                                            color: RSColor.dark,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      InkWell(
                                        onTap: () =>
                                            controller.toggleFav(videoId),
                                        borderRadius: BorderRadius.circular(30),
                                        child: Container(
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            color: isFav
                                                ? Colors.red.withOpacity(.12)
                                                : RSColor.light,
                                            shape: BoxShape.circle,
                                          ),
                                          child: Icon(
                                            isFav
                                                ? Icons.favorite
                                                : Icons.favorite_border_rounded,
                                            color: isFav
                                                ? Colors.red
                                                : RSColor.dark,
                                            size: 20,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            });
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
