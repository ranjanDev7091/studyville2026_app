import 'package:simple_barcode_scanner/simple_barcode_scanner.dart';
import 'package:studyville/constant/rs_c.dart';
import 'package:studyville/constant/rs_u.dart';
import 'package:studyville/model/category_model.dart';
import 'package:studyville/model/rs_books_model.dart';
import 'package:studyville/screens/rc_book_click_master/books_click_event_binding.dart';
import 'package:studyville/screens/rc_book_click_master/books_click_event_view.dart';
import 'package:studyville/screens/verification/verificationcontroller.dart';
import 'package:studyville/utils/rs_s_s.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app_route/app_pages.dart';
import '../../db/cache/preference_handler.dart';
import '../../utils/rs_l_t_s_am.dart';
import '../../widget/rs_app_bar.dart';
import '../../widget/rs_t_i_b.dart';
import '../../widget/styles/rs_style.dart';
import '../bookmark_list_screen/bookmark_list_view.dart';
import '../cbt_webview/cbt_webview.dart';
import '../profile_screen/profile_screen.dart';
import '../scanned_data/scanned_model.dart';
import '../splash/splash_view.dart';

class VerificationView extends GetView<VerificationController> {
  @override
  final VerificationController controller = Get.put(VerificationController());

  // ValueNotifier to track the drawer state
  final ValueNotifier<bool> _isDrawerOpen = ValueNotifier(false);
  final ValueNotifier<bool> _isNotificationOpen = ValueNotifier(false);

  VerificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffD69A1E),
      appBar: AppBar(
        toolbarHeight: 73,
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xffD69A1E),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(
              "assets/images/studyville_logo.png",
              height: 41,
              width: 175,
            ),
          ],
        ),
        actions: [
          InkWell(
            onTap: () {
              //Toggle the drawer state
              _isDrawerOpen.value = !_isDrawerOpen.value;
              Get.to(
                DrawerOpen(),
                transition: Transition.upToDown,
                curve: Curves.easeInOut,
                duration: const Duration(milliseconds: 600),
              );
            },
            child: CircleAvatar(
              backgroundColor: const Color(0xffF5E6C7),
              radius: 20,
              child: Image.asset(
                "assets/images/settings_icon.png",
                height: 24,
                width: 24,
              ),
            ),
          ),
          const SizedBox(width: 10),
          InkWell(
            onTap: () {
              _isNotificationOpen.value = !_isNotificationOpen.value;
              Get.to(
                NotificationOpen(),
                transition: Transition.upToDown,
                curve: Curves.easeInOut,
                duration: const Duration(milliseconds: 600),
              );
            },
            child: CircleAvatar(
              backgroundColor: const Color(0xffF5E6C7),
              radius: 20,
              child: Image.asset(
                "assets/images/notification_icon.png",
                height: 26,
                width: 20,
              ),
            ),
          ),
          const SizedBox(width: 18),
        ],
      ),
      body: Stack(
        children: [
          Positioned(
            right: 0,
            left: 16,
            top: 16,
            bottom: 16,
            child: Container(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(25),
                  bottomLeft: Radius.circular(25),
                ),
                color: Color(0xffF5E6C7),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 16, top: 16, bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 60),
                        const Text(
                          'Hello,',
                          style: TextStyle(
                            color: Color(0xff8F650F),
                            fontSize: 52,
                            fontWeight: FontWeight.w700,
                            height: 0.7,
                          ),
                        ),
                        Obx(
                          () => Text(
                            controller.userName.value,
                            style: const TextStyle(
                              color: Color(0xffD69A1E),
                              fontSize: 38,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    // SizedBox(height: 290),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: 102,
                          width: 338,
                          child: Text(
                            'Learn anytime,\nanywhere.',
                            style: TextStyle(
                              color: Color(0xffD69A1E),
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.31,
                              fontSize: 42,
                              height: 1.2,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () async {
                                  var res = await Get.to(
                                    () => const SimpleBarcodeScannerPage(),
                                  );
                                  if (res != null) {
                                    controller.getVideoByScann(res);
                                  }
                                },
                                child: Container(
                                  height: 114,
                                  // width: 160,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12.5),
                                    color: const Color(0xffD69A1E),
                                  ),
                                  child: const Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.qr_code_scanner,
                                        color: Color(0xffF5E6C7),
                                        size: 50,
                                      ),
                                      Text(
                                        'Scan',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  Get.toNamed(Routes.HOME);
                                  //Get.to(ReplaceVerificationView());
                                },
                                child: Container(
                                  height: 114,
                                  // width: 160,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: const Color(0xffD69A1E),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        "assets/images/manual_icon.png",
                                        width: 44,
                                        height: 44,
                                      ),
                                      const Text(
                                        'Manual',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 140,
            right: 0,
            child: Image.asset("assets/images/ellipse_img5.png"),
          ),
          Positioned(
            right: 0,
            top: 140,
            child: Image.asset("assets/images/pen_img.png"),
          ),
          Positioned(
            left: 15,
            top: 200,
            child: Image.asset("assets/images/book_img.png"),
          ),
        ],
      ),
    );
  }
}

class ReplaceVerificationView extends GetView<VerificationController> {
  final ValueNotifier<bool> _isDrawerOpen = ValueNotifier(false);
  final ValueNotifier<bool> _isNotificationOpen = ValueNotifier(false);

  ReplaceVerificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffD69A1E),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xffD69A1E),
        title: Row(
          children: [
            Image.asset(
              "assets/images/studyville_logo.png",
              //scale: 2,
              height: 41,
              width: 175,
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              _isDrawerOpen.value = !_isDrawerOpen.value;
              Get.to(DrawerOpen());
            },
            icon: Image.asset("assets/images/setting.png"),
          ),
          IconButton(
            onPressed: () {
              _isNotificationOpen.value = !_isNotificationOpen.value;
              Get.to(NotificationOpen());
            },
            icon: Image.asset("assets/images/notification.png"),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
            child: RichText(
              text: const TextSpan(
                children: [
                  TextSpan(
                    text: 'Hello, ',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: Color(0xffFFFFFF),
                    ),
                  ),
                  TextSpan(
                    text: 'Priyesh',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w400,
                      color: Color(0xffFFFFFF),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () async {
                    var res = await Get.to(
                      () => const SimpleBarcodeScannerPage(),
                    );
                    if (res != null) {
                      controller.getVideoByScann(res);
                    }
                  },
                  child: Container(
                    height: 50,
                    width: 175,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: const Color(0xffF5E6C7),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/images/qr_code_scanner.png",
                          color: Colors.black,
                          scale: 2,
                        ),
                        const Text('  Scan'),
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.toNamed(Routes.HOME);
                  },
                  child: Container(
                    height: 50,
                    width: 175,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: const Color(0xffF5E6C7),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/images/manual_icon.png",
                          color: Colors.black,
                          scale: 2,
                        ),
                        const Text('  Manual'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          //SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.only(left: 16, top: 16, bottom: 16),
            child: Container(
              height: 590,
              width: 380,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                ),
                color: Color(0xffF5E6C7),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 16, top: 16, bottom: 16),
                child: Column(
                  children: [
                    tabsWidget(context),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        Image.asset("assets/images/info.png"),
                        const Text(
                          " Scan or click Manual to start learning",
                          style: TextStyle(
                            color: Color(0xff8F650F),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Expanded(
                      child: Obx(() {
                        if (controller.sharedValue.value == "Recent Books") {
                          return Obx(
                            () => GestureDetector(
                              onTap: controller.cycleContainer,
                              child: Container(
                                child: controller
                                    .changeContainer[controller.count.value],
                              ),
                            ),
                          );
                          //return Obx(() => Container(child: controller.changeContainer[controller.count.value]));
                          // return Expanded(
                          //   flex: 1,
                          //   child: Obx(
                          //     () => controller.videoList.isEmpty &
                          //             controller.pdfList.isEmpty
                          //         ? Column(
                          //             children: [
                          //               Expanded(
                          //                 flex: 1,
                          //                 child: AppLottie.emp_d
                          //                     .build(height: 200),
                          //               ),
                          //             ],
                          //           )
                          //         :
                          //         // uncomment below to see the 'Content' tab section
                          //         // GridView.count(
                          //         //   scrollDirection: Axis.vertical,
                          //         //   //scrollDirection: Axis.horizontal,
                          //         //   crossAxisCount:
                          //         //   GetPlatform.isAndroid
                          //         //       ? 2
                          //         //       : 6,
                          //         //   children: controller.getVideoList1(
                          //         //       controller.videoList.value, context),
                          //         // ),
                          //
                          //         // ListView(children: controller.getVideoList1(
                          //         //         controller.videoList.value, context),
                          //         // )
                          //         ListView.builder(
                          //             //padding: const EdgeInsets.all(8.0),
                          //             itemCount:
                          //                 10, // Change this to the number of items you want
                          //             itemBuilder: (context, index) {
                          //               return Padding(
                          //                 padding: const EdgeInsets.only(
                          //                     bottom: 8.0, right: 12),
                          //                 child: Container(
                          //                   height: 110,
                          //                   decoration: BoxDecoration(
                          //                     borderRadius:
                          //                         BorderRadius.circular(12),
                          //                     color: Color(0xffF5E6C7),
                          //                     // color: Colors.blue,
                          //                   ),
                          //                   child: Stack(
                          //                     children: [
                          //                       Positioned(
                          //                         //left: 8,
                          //                         top: 10,
                          //                         child: Image.asset(
                          //                             "assets/images/video_img.png"),
                          //                       ),
                          //                       Positioned(
                          //                         left: 180,
                          //                         //top: 10,
                          //                         child: Container(
                          //                           height: 90,
                          //                           width: 190,
                          //                           child: Column(
                          //                             children: [
                          //                               Row(
                          //                                 children: [
                          //                                   Container(
                          //                                     padding: EdgeInsets
                          //                                         .symmetric(
                          //                                             horizontal:
                          //                                                 8.0,
                          //                                             vertical:
                          //                                                 1),
                          //                                     decoration:
                          //                                         BoxDecoration(
                          //                                       color: Color(
                          //                                           0xff8F650F),
                          //                                       borderRadius:
                          //                                           BorderRadius
                          //                                               .circular(
                          //                                                   12),
                          //                                     ),
                          //                                     child: Text(
                          //                                       "Part ${index + 1}", // Dynamically set the part number
                          //                                       style:
                          //                                           TextStyle(
                          //                                         color: Colors
                          //                                             .white,
                          //                                         fontSize:
                          //                                             12,
                          //                                         fontWeight:
                          //                                             FontWeight
                          //                                                 .bold,
                          //                                       ),
                          //                                     ),
                          //                                   ),
                          //                                   SizedBox(
                          //                                       width: 2),
                          //                                   Text(
                          //                                     "Chapter ${index + 2}", // Dynamically set the chapter number
                          //                                     style:
                          //                                         TextStyle(
                          //                                       fontSize: 14,
                          //                                       fontWeight:
                          //                                           FontWeight
                          //                                               .w600,
                          //                                       color: Colors
                          //                                           .black,
                          //                                     ),
                          //                                   ),
                          //                                   SizedBox(
                          //                                     width: 28,
                          //                                   ),
                          //                                   //Icon(Icons.more_vert, color: Color(0xff8F650F)),
                          //                                   InkWell(
                          //                                     onTap: () {
                          //                                       showMenu(
                          //                                         context:
                          //                                             context,
                          //                                         position: RelativeRect
                          //                                             .fromLTRB(
                          //                                                 250,
                          //                                                 300,
                          //                                                 0,
                          //                                                 0), // Adjust menu position as needed
                          //                                         items: [
                          //                                           PopupMenuItem(
                          //                                             value:
                          //                                                 'Edit',
                          //                                             child: Text(
                          //                                                 'Edit'),
                          //                                           ),
                          //                                           PopupMenuItem(
                          //                                             value:
                          //                                                 'Delete',
                          //                                             child: Text(
                          //                                                 'Delete'),
                          //                                           ),
                          //                                         ],
                          //                                       ).then(
                          //                                           (value) {
                          //                                         // Handle menu selection
                          //                                         if (value ==
                          //                                             'Edit') {
                          //                                           print(
                          //                                               'Edit clicked');
                          //                                         } else if (value ==
                          //                                             'Delete') {
                          //                                           print(
                          //                                               'Delete clicked');
                          //                                         }
                          //                                       });
                          //                                     },
                          //                                     borderRadius:
                          //                                         BorderRadius
                          //                                             .circular(
                          //                                                 20), // For ripple effect boundary
                          //                                     child: Padding(
                          //                                       padding:
                          //                                           const EdgeInsets
                          //                                               .all(
                          //                                               8.0), // Adds a touch area around the icon
                          //                                       child: Icon(
                          //                                           Icons
                          //                                               .more_vert,
                          //                                           color: Color(
                          //                                               0xff8F650F)),
                          //                                     ),
                          //                                   )
                          //                                 ],
                          //                               ),
                          //                               Row(
                          //                                 children: [
                          //                                   Text(
                          //                                     "अपना घर",
                          //                                     style:
                          //                                         TextStyle(
                          //                                       fontSize: 14,
                          //                                       fontWeight:
                          //                                           FontWeight
                          //                                               .bold,
                          //                                       color: Color(
                          //                                           0xff8F650F),
                          //                                     ),
                          //                                   ),
                          //                                 ],
                          //                               ),
                          //                               SizedBox(
                          //                                 height: 7,
                          //                               ),
                          //                               Row(
                          //                                 children: [
                          //                                   Text(
                          //                                     "Tarang\nCL Series",
                          //                                     style:
                          //                                         TextStyle(
                          //                                       fontSize: 12,
                          //                                     ),
                          //                                   ),
                          //                                   SizedBox(
                          //                                     width: 25,
                          //                                   ),
                          //                                   Text(
                          //                                     "\n 03:15 minutes",
                          //                                     style: TextStyle(
                          //                                         fontSize:
                          //                                             12,
                          //                                         fontWeight:
                          //                                             FontWeight
                          //                                                 .w500),
                          //                                   ),
                          //                                 ],
                          //                               ),
                          //                             ],
                          //                           ),
                          //                         ),
                          //                       ),
                          //                       Positioned(
                          //                         bottom: 26,
                          //                         right: 4,
                          //                         child: Container(
                          //                           height: 30,
                          //                           width: 80,
                          //                           decoration: BoxDecoration(
                          //                             borderRadius:
                          //                                 BorderRadius
                          //                                     .circular(8),
                          //                             color:
                          //                                 Color(0xffCCAD6E),
                          //                           ),
                          //                           child: Row(
                          //                             mainAxisAlignment:
                          //                                 MainAxisAlignment
                          //                                     .center,
                          //                             children: [
                          //                               Icon(
                          //                                 Icons
                          //                                     .watch_later_outlined,
                          //                                 color: Colors.white,
                          //                                 size: 20,
                          //                               ),
                          //                               Text(
                          //                                 " Recently\n watched",
                          //                                 style: TextStyle(
                          //                                     fontSize: 10,
                          //                                     height: 1),
                          //                               ),
                          //                             ],
                          //                           ),
                          //                         ),
                          //                       ),
                          //                     ],
                          //                   ),
                          //                 ),
                          //               );
                          //             },
                          //           ),
                          //   ),
                          // );
                        } else if (controller.sharedValue.value ==
                            "Your Books") {
                          return _mobile(context);
                        } else {
                          return const Center(
                            child: Text(
                              "Select a tab to view content",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                              ),
                            ),
                          );
                        }
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget tabsWidget(BuildContext context) {
    // Initialize sharedValue to "Your Books" by default
    controller.sharedValue.value = "Your Books";

    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: Obx(
          () => Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    controller.sharedValue.value = "Your Books";
                    controller.onUpdateValue("Your Books");
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                      horizontal: 30,
                    ),
                    decoration: BoxDecoration(
                      color: controller.sharedValue.value == "Your Books"
                          ? const Color(0xff8F650F)
                          : const Color(0xffD69A1E),
                      // border: Border.all(
                      //   color: controller.sharedValue.value != "Your Books"
                      //       ? Color(0xff8F650F)
                      //       : Colors.transparent,
                      //   width: 2,
                      //   strokeAlign: BorderSide.strokeAlignInside,
                      // ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    //alignment: Alignment.center,
                    child: Row(
                      //mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset("assets/images/your_book_icon.png"),
                        const Text(
                          "  Your Books",
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(
                width: 12,
              ), // Add spacing between the tabs if needed
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    controller.sharedValue.value = "Recent Books";
                    controller.onUpdateValue("Recent Books");
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.symmetric(
                      vertical: 18,
                      horizontal: 20,
                    ),
                    decoration: BoxDecoration(
                      color: controller.sharedValue.value == "Recent Books"
                          ? const Color(0xff8F650F)
                          : const Color(0xffD69A1E),
                      // border: Border.all(
                      //   color: controller.sharedValue.value != "Recent Book"
                      //       ? Color(0xff8F650F)
                      //       : Colors.transparent,
                      //   width: 2,
                      //   strokeAlign: BorderSide.strokeAlignInside,
                      // ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    //alignment: Alignment.center,
                    child: Row(
                      //mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset("assets/images/recent_book_icon.png"),
                        const Text(
                          "  Recent Books",
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _mobile(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          right: 0,
          top: 20,
          child: Image.asset("assets/images/ellipse_img7.png"),
        ),
        Positioned(
          right: 65,
          top: 30,
          child: Image.asset("assets/images/girl_image2.png"),
        ),
        const SizedBox(
          width: 400,
          //color: Colors.blue,
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Text(
              "Uhh!!\nYou dont't have\nany Saved\nbooks.",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w900,
                color: Color(0xffD69A1E),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class DrawerOpen extends StatelessWidget {
  final ValueNotifier<bool> _isDrawerOpen = ValueNotifier(false);

  DrawerOpen({super.key});

  @override
  Widget build(BuildContext context) {
    final VerificationController controller = Get.put(VerificationController());
    return ValueListenableBuilder<bool>(
      valueListenable: _isDrawerOpen,
      builder: (context, isDrawerOpen, child) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
          height: isDrawerOpen ? MediaQuery.of(context).size.height : 0,
          width: MediaQuery.of(context).size.width,
          child: Scaffold(
            backgroundColor: RSColor.primary,
            appBar: AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: RSColor.primary,
              title: Row(
                children: [
                  Image.asset(
                    "assets/images/web-studyville-logo.png",
                    height: 41,
                    width: 175,
                  ),
                ],
              ),
              actions: [
                InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child:  CircleAvatar(
                    backgroundColor: RSColor.light,
                    radius: 20,
                    child: Icon(Icons.close, color: RSColor.dark),
                  ),
                ),
                const SizedBox(width: 16),
              ],
            ),
            body: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    top: 40,
                    right: 16,
                    left: 16,
                    bottom: 16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.5),
                              color: RSColor.light,
                            ),
                            child: Stack(
                              children: [
                                Positioned(
                                  child: Image.asset(
                                    "assets/images/ellipse_img1.png",
                                  ),
                                ),
                                Positioned(
                                  child: Row(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Text(
                                                  controller.userName.value,
                                                  style:  TextStyle(
                                                    fontWeight: FontWeight.w700,
                                                    color: RSColor.dark,
                                                    fontSize: 18,
                                                    height: 2,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Image.asset(
                                                  "assets/images/school_icon.png",
                                                  height: 13.5,
                                                  width: 16.5,
                                                ),
                                                const SizedBox(width: 8),
                                                const Text(
                                                  'Class 2',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                    color: Color(0xff585858),
                                                    fontSize: 10,
                                                    height: 1.7,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Image.asset(
                                                  "assets/images/call_icon.png",
                                                  height: 18,
                                                  width: 18,
                                                ),
                                                const SizedBox(width: 8),
                                                Text(
                                                  controller.userPhone.value,
                                                  // '  9783823236',
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                    color: Color(0xff585858),
                                                    fontSize: 10,
                                                    height: 1.7,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Image.asset(
                                                  "assets/images/time_icon.png",
                                                  height: 18,
                                                  width: 18,
                                                ),
                                                const SizedBox(width: 8),
                                                const Text(
                                                  'Enrolled Since 20 Nov 2024',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                    color: Color(0xff585858),
                                                    fontSize: 10,
                                                    height: 1.7,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      const Spacer(),
                                      Obx(
                                        () => Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Column(
                                            children: [
                                              controller.userProfileImg.value ==
                                                      ""
                                                  ? Image.asset(
                                                      "assets/images/profile_img.png",
                                                      fit: BoxFit.cover,
                                                      height: 94,
                                                      width: 94,
                                                    )
                                                  : ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            8,
                                                          ),
                                                      child: Image.network(
                                                        controller
                                                            .userProfileImg
                                                            .value,
                                                        fit: BoxFit.cover,
                                                        height: 94,
                                                        width: 94,
                                                        loadingBuilder:
                                                            (
                                                              BuildContext
                                                              context,
                                                              Widget child,
                                                              ImageChunkEvent?
                                                              loadingProgress,
                                                            ) {
                                                              if (loadingProgress ==
                                                                  null) {
                                                                return child; // Image is fully loaded
                                                              } else {
                                                                return Container(
                                                                  height: 94,
                                                                  width: 94,
                                                                  alignment:
                                                                      Alignment
                                                                          .center,
                                                                  child: const CircularProgressIndicator(
                                                                    // value: loadingProgress.expectedTotalBytes != null
                                                                    //     ? loadingProgress.cumulativeBytesLoaded / (loadingProgress.expectedTotalBytes ?? 1)
                                                                    //     : null, // Show indeterminate loader if total bytes are unknown
                                                                  ),
                                                                );
                                                              }
                                                            },
                                                        errorBuilder:
                                                            (
                                                              context,
                                                              error,
                                                              stackTrace,
                                                            ) {
                                                              return Container(
                                                                height: 94,
                                                                width: 94,
                                                                alignment:
                                                                    Alignment
                                                                        .center,
                                                                child: const Icon(
                                                                  Icons.error,
                                                                  color: Colors
                                                                      .red,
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
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          Align(
                            alignment: Alignment.centerRight,
                            child: InkWell(
                              onTap: () => Get.off(
                                () => Scaffold(
                                  backgroundColor: Colors.white,
                                  appBar: CbtAppBar(
                                    title: "Profile update",
                                    onBackData: () {
                                      Get.back();
                                    },
                                  ),
                                  body: const MoreScreen(),
                                ),
                              ),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: 10,
                                  horizontal: ReoSparkSize.getWeb() ? 100 : 16,
                                ),
                                // height: 52,
                                // width: 193,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12.5),
                                  color: RSColor.light,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/images/pen_icon.png",
                                      height: 24,
                                      width: 24,
                                    ),
                                    const SizedBox(width: 8),
                                     Text(
                                      "Edit Student Profile",
                                      style: TextStyle(
                                        color: RSColor.medieum,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Important Links",
                            style: TextStyle(
                              color: Color(0xffFFFFFF),
                              fontWeight: FontWeight.w700,
                              fontSize: 24,
                              height: 1,
                            ),
                          ),
                          const SizedBox(height: 16),
                          InkWell(
                            onTap: () {
                              Get.off(
                                const CbtWebView(
                                  url:
                                      "https://studentadvisorbooks.in/privacy-policy/",
                                  title: "Privacy Policy",
                                ),
                                transition: Transition.fadeIn,
                                duration: const Duration(milliseconds: 400),
                              );
                              // )!
                              //     .then((value) =>
                              //         Get.to(BottomNavigationMain()));
                            },
                            child: Container(
                              height: 52,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: RSColor.light,
                              ),
                              child: ListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                leading: Image.asset(
                                  "assets/images/privacy_icon.png",
                                  height: 24,
                                  width: 24,
                                ),
                                title:  Text(
                                  "Privacy Policy",
                                  style: TextStyle(
                                    color: RSColor.medieum,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
                                  ),
                                ),
                                trailing:  Icon(
                                  Icons.arrow_forward_ios,
                                  color: RSColor.dark,
                                  size: 24,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          // InkWell(
                          //     onTap: () {
                          //       Get.to(BookmarkListView());
                          //     },
                          //     child: Container(
                          //         height: 52,
                          //         decoration: BoxDecoration(
                          //           borderRadius: BorderRadius.circular(12),
                          //           color: const Color(0xffF5E6C7),
                          //         ),
                          //         child: ListTile(
                          //             contentPadding:
                          //             const EdgeInsets.symmetric(horizontal: 8),
                          //             leading: Icon(Icons.bookmarks_outlined, color: Color(0xff8F650F), size: 24),
                          //             title: const Text(
                          //               "My Bookmark List",
                          //               style: TextStyle(
                          //                   color: Color(0xffD69A1E),
                          //                   fontWeight: FontWeight.w700,
                          //                   fontSize: 16),
                          //             ),
                          //             trailing: const Icon(
                          //                 Icons.arrow_forward_ios,
                          //                 color: Color(0xff8F650F),
                          //                 size: 24)))),
                          const SizedBox(height: 16),
                          InkWell(
                            onTap: () {
                              Get.off(
                                const CbtWebView(
                                  url:
                                      "https://studentadvisorbooks.in/terms-conditions/",
                                  title: "Term & Condition",
                                ),
                                // )!.then(
                                // (value) => Get.to(BottomNavigationMain()),
                                transition: Transition.fadeIn,
                                duration: const Duration(milliseconds: 400),
                              );
                            },
                            child: Container(
                              height: 52,
                              // width: 357,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: RSColor.light,
                              ),
                              child: ListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                leading: Image.asset(
                                  "assets/images/terms_icon.png",
                                  height: 24,
                                  width: 24,
                                ),
                                title:  Text(
                                  "Terms & Conditions",
                                  style: TextStyle(
                                    color: RSColor.medieum,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                trailing:  Icon(
                                  Icons.arrow_forward_ios,
                                  size: 24,
                                  color: RSColor.dark,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          InkWell(
                            onTap: () {
                              RSLTSAM.showPresenceAlert(
                                title: "Logout!!",
                                message: "Are you sure to logout?",
                                onCancel: () => Get.back(),
                                onConfirm: () async {
                                  prefHandler.logout();
                                  Get.to(const SplashView());
                                  // Get.toNamed(Routes.HOME_ADMIN);
                                },
                              );
                            },
                            child: Container(
                              height: 52,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: RSColor.light,
                              ),
                              child: ListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                leading: Image.asset(
                                  "assets/images/logout_icon.png",
                                  height: 24,
                                  width: 24,
                                ),
                                title:  Text(
                                  "Logout",
                                  style: TextStyle(
                                    color:RSColor.medieum,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
                                  ),
                                ),
                                trailing:  Icon(
                                  Icons.arrow_forward_ios,
                                  size: 24,
                                  color: RSColor.dark,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        height: 44,
                        width: 151,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: RSColor.light,
                        ),
                        child: InkWell(
                          onTap: () {
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              builder: (BuildContext context) {
                                return Container(
                                  height: 300, // Height of the BottomSheet
                                  decoration:  BoxDecoration(
                                    color: RSColor.light,
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(20),
                                      topRight: Radius.circular(20),
                                    ),
                                  ),
                                  child: Center(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                         Text(
                                          "Content Goes Here",
                                          style: TextStyle(
                                            color:RSColor.dark,
                                            fontSize: 18,
                                          ),
                                        ),
                                        const SizedBox(height: 20),
                                        ElevatedButton(
                                          onPressed: () => Get.back(),
                                          child: const Text("Close"),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/get_support_icon.png",
                                height: 24,
                                width: 24,
                              ),
                               Text(
                                " Get Support",
                                style: TextStyle(
                                  color: RSColor.dark,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15.68,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Image.asset("assets/images/ellipse_img2.png"),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class NotificationOpen extends StatelessWidget {
  final ValueNotifier<bool> _isNotificationOpen = ValueNotifier(false);

  NotificationOpen({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: _isNotificationOpen,
      builder: (context, isNotificationOpen, child) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          height: isNotificationOpen ? MediaQuery.of(context).size.height : 0,
          width: MediaQuery.of(context).size.width,
          child: Scaffold(
            backgroundColor: RSColor.primary,
            body: Stack(
              children: [
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          "assets/images/empty_notification_box.png",
                          height: 149,
                        ),
                        const SizedBox(height: 16),
                        Container(height: 3, width: 287, color: Colors.white),
                        const SizedBox(height: 7),
                        const Text(
                          "We will notify you when there's\nsomething new",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            height: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: Image.asset("assets/images/ellipse_img3.png"),
                ),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: Image.asset("assets/images/ellipse_img4.png"),
                ),
                Column(
                  children: [
                    const SizedBox(height: 50),
                    Padding(
                      padding: const EdgeInsets.only(left: 16, right: 16),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/images/web-studyville-logo.png",
                            scale: 2,
                          ),
                          const Spacer(),
                          InkWell(
                            onTap: () {
                              Get.back();
                            },
                            child:  CircleAvatar(
                              backgroundColor: RSColor.light,
                              radius: 20,
                              child: Icon(
                                Icons.close,
                                color: RSColor.dark,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
