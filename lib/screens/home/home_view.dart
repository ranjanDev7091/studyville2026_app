
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constant/rs_c.dart';
import '../../constant/rs_im.dart';
import '../../utils/rs_s_s.dart';
import '../online_learn/pg_online_learn.dart';
import '../rc_book_click_master/books_click_event_view.dart';
import '../scanned_data/scanned_controller.dart';
import 'home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RSColor.primary,
      body: Container(child: _mobile(Get.context!)),
    );
  }

  Widget _mobile(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.max,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Obx(
            () => RichText(
              text: TextSpan(
                children: [
                  const TextSpan(
                    text: 'Hello, ',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: Color(0xffFFFFFF),
                    ),
                  ),
                  TextSpan(
                    text: controller.userName.value,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: Color(0xffFFFFFF),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                  Get.put(ScannedController());
                  Get.off(ScanAgainPage());
                },
                child: Container(
                  height: 46,
                  width: 85,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.5),
                    color: RSColor.light,
                  ),
                  child:  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.arrow_back_ios,
                        color: RSColor.dark,
                        size: 24,
                      ),
                      Text(
                        'Back',
                        style: TextStyle(
                          fontSize: 15.68,
                          color: RSColor.dark,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Expanded(
              //   child: GestureDetector(
              //     onTap: () async {
              //       var res = await Get.to(
              //         () => const SimpleBarcodeScannerPage(),
              //       );
              //       if (res != null && res != "-1") {
              //         controller.getVideoByScann(res);
              //       }
              //     },
              //     child: Container(
              //       height: 46,
              //       // width: 261,
              //       decoration: BoxDecoration(
              //         borderRadius: BorderRadius.circular(12.5),
              //         color:RSColor.light,
              //       ),
              //       child: const Row(
              //         // mainAxisAlignment: MainAxisAlignment.center,
              //         children: [
              //           SizedBox(width: 24),
              //           Icon(Icons.qr_code_scanner, size: 20),
              //           SizedBox(width: 16),
              //           Text(
              //             'Scan a new book',
              //             style: TextStyle(
              //               fontWeight: FontWeight.w600,
              //               fontSize: 15.68,
              //               color: Color(0xff585858),
              //             ),
              //           ),
              //         ],
              //       ),
              //     ),
              //   ),
              // ),
              // const SizedBox(width: 16),
            ],
          ),
        ),
        Obx(() {
          final containerHeight =
              controller.count.value == 2 &&
                  controller.sharedValue.value == "Recent Books"
              ? 0.0
              : 100.0;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 600),
            height: containerHeight,
            curve: Curves.easeInOut,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () => Get.to(LearnPage()),
                      child: Container(
                        height: 85.94,
                        decoration: BoxDecoration(
                          color: RSColor.light,
                          borderRadius: BorderRadius.circular(12.5),
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              right: 0,
                              bottom: 0,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.asset(
                                  "assets/images/ellipse_img10.png",
                                ),
                              ),
                            ),

                            Positioned(
                              right: 4,
                              bottom: 4,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.asset(
                                  "assets/images/learn_image.png",
                                  height: 55,
                                  width: 59,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 7,
                                top: 14,
                                bottom: 2,
                                right: 2,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                   Text(
                                    'Learn',
                                    style: TextStyle(
                                      fontSize: 22,
                                      color: RSColor.dark,
                                      fontWeight: FontWeight.w900,
                                      height: 0.4,
                                    ),
                                  ),
                                  SizedBox(height: 24),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                       Text(
                                        // '\nStart\nLearning\nhere',
                                        'Start Learning here',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color:RSColor.dark,
                                          fontWeight: FontWeight.w900,
                                          height: 1.2,
                                        ),
                                      ),
                                      // Image.asset(
                                      //   "assets/images/learn_image.png",
                                      //   height: 55,
                                      //   width: 59,
                                      // ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: 16),
                  Visibility(
                    visible: controller.getShowTG(),
                    child: Expanded(
                      child: InkWell(
                        onTap: () => {
                          showDialog<String>(
                            context: Get.context!,
                            builder: (BuildContext context) =>
                                Dialog.fullscreen(
                                  //child: ApplicationTgActivity(),
                                ),
                          ).then((v) {
                            Get.back();
                          }),
                        },
                        child: Container(
                          height: 86,
                          decoration: BoxDecoration(
                            color: RSColor.light,
                            borderRadius: BorderRadius.circular(12.5),
                          ),
                          child: Stack(
                            children: [
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.asset(
                                    "assets/images/ellipse_img10.png",
                                  ),
                                ),
                              ),
                              Positioned(
                                right: 4,
                                bottom: 4,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.asset(
                                    RSIMethod.tg,
                                    height: 55,
                                    width: 59,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 8,
                                  top: 12,
                                  bottom: 2,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                     Text(
                                      'TG',
                                      style: TextStyle(
                                        fontSize: 22,
                                        color:RSColor.dark,
                                        fontWeight: FontWeight.w900,
                                        height: 0.4,
                                      ),
                                    ),
                                    SizedBox(height: 24),
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                         Text(
                                          'Test Generator',
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: RSColor.dark,
                                            fontWeight: FontWeight.w500,
                                            height: 1.2,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                ],
              ),
            ),
          );
        }),
        Expanded(
          child: Obx(() {
            final isCollapsed =
                controller.count.value == 2 &&
                controller.sharedValue.value == "Recent Books";
            return Stack(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                  margin: EdgeInsets.only(
                    left: 16,
                    bottom: isCollapsed ? 0 : 16,
                  ),
                  padding: EdgeInsets.only(
                    left: 16,
                    top: 16,
                    bottom: isCollapsed ? 0 : 0,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(25),
                      bottomLeft: Radius.circular(isCollapsed ? 0 : 25),
                    ),
                    color:RSColor.light,
                  ),
                  child: Column(
                    children: [
                      tabsWidget(),
                      const SizedBox(height: 16),
                      Expanded(
                        child: Obx(() {
                          return Stack(
                            children: [
                              controller.getfavVideoList1(controller.booksData, Get.context!,).isEmpty
                                  ? _mobile1(controller)
                                  : GridView.count(
                                      padding: EdgeInsets.only(
                                        right: 16,
                                        bottom: 16,
                                      ),
                                      crossAxisSpacing: 16,
                                      mainAxisSpacing: 16,
                                      childAspectRatio: 0.8,
                                      crossAxisCount: ReoSparkSize.getWeb()
                                          ? 4 : 2,
                                      children: controller.getfavVideoList1(
                                        controller.booksData,
                                        Get.context!,
                                      ),
                                    ),
                              Align(
                                alignment: Alignment.bottomRight,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    right: 16,
                                    bottom: 16,
                                  ),
                                  child: IconButton(
                                    style: IconButton.styleFrom(
                                      backgroundColor: RSColor.dark,
                                      padding: EdgeInsets.all(12),
                                    ),
                                    onPressed: () {

                                      if (controller.sharedValue.value == "Recent Books") {
                                        controller.getRecentList(
                                          isFavBook: !controller.isBooks.value,
                                        );
                                        controller.isBooks.value = !controller.isBooks.value;
                                      } else {
                                        controller.getFavouriteList(
                                          isFavBook: !controller.isBooks.value,
                                        );
                                        controller.isBooks.value = !controller.isBooks.value;
                                      }
                                    },
                                    icon: Icon(
                                      controller.isBooks.value
                                          ? Icons.videocam_sharp
                                          : Icons.menu_book,
                                      color: Colors.white,
                                      size: 24,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        }),
                      ),
                    ],
                  ),
                ),
                Obx(
                  () => controller.isLoading.value
                      ? Container(
                          margin: const EdgeInsets.only(left: 16, bottom: 16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: const Radius.circular(25),
                              bottomLeft: Radius.circular(isCollapsed ? 0 : 25),
                            ),
                            color: RSColor.light,
                          ),
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            );
          }),
        ),
      ],
    );
  }

  Widget tabsWidget() {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Obx(
        () => Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  controller.sharedValue.value = "History";
                  controller.isBooks.value=true;
                  controller.getFavouriteList(
                    isFavBook: controller.isBooks.value,
                  );
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 30,
                  ),
                  decoration: BoxDecoration(
                    color: controller.sharedValue.value == "History"
                        ? RSColor.dark
                        : RSColor.medieum,
                    borderRadius: BorderRadius.circular(12.5),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.favorite_border,
                        color: Colors.white,
                        size: 24,
                      ),
                      SizedBox(width: 8),
                      Text(
                        "Favourite",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  controller.sharedValue.value = "Recent Books";
                  controller.isBooks.value=true;
                  controller.getRecentList(isFavBook: controller.isBooks.value);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 20,
                  ),
                  decoration: BoxDecoration(
                    color: controller.sharedValue.value == "Recent Books"
                        ? RSColor.dark
                        : RSColor.medieum,
                    borderRadius: BorderRadius.circular(12.5),
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        "assets/images/recent_book_icon.png",
                        height: 24,
                        width: 24,
                      ),
                      const Text(
                        "  Recent",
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
    );
  }

  Widget _mobile1(HomeController controller) {
    return Stack(
      children: [
        Positioned(
          right: 0,
          top: 20,
          child: Image.asset("assets/images/ellipse_img11.png"),
        ),
        Positioned(
          right: 30,
          top: 15,
          height: 232,
          width: 128,
          child: Image.asset("assets/images/girl_image2.png"),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            children: [
              Row(
                children: [
                  Image.asset("assets/images/info.png"),
                  controller.sharedValue.value == "Recent Books"
                      ? Text(
                          "Toggle to Recent Videos for detailed view",
                          style: TextStyle(
                            color: RSColor.dark,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        )
                      : Text(
                          "Toggle to Recent Favourite for detailed view",
                          style: TextStyle(
                            color: RSColor.dark,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                ],
              ),
              const Spacer(),
              Row(
                children: [
                  controller.sharedValue.value == "Recent Books"
                      ? Text(
                          "Uhh!!\nYour Recent list\nis empty.",
                          style: TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.w900,
                            color: RSColor.primary,
                            height: 1.2,
                          ),
                        )
                      : Text(
                          "Uhh!!\nYour Favourite list\nis empty.",
                          style: TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.w900,
                            color:RSColor.primary,
                            height: 1.2,
                          ),
                        ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
