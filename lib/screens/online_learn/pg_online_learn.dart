import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constant/rs_c.dart';
import '../../constant/rs_im.dart';
import '../../constant/rs_u.dart';
import '../../model/rs_books_model.dart';
import '../../utils/rs_s_s.dart';
import '../../widget/emoticons.dart';
import '../../widget/rs_app_bar.dart';
import '../../widget/rs_lottie.dart';
import '../../widget/rs_t_i_b.dart';
import '../../widget/styles/rs_style.dart';
import '../classes/classes_view.dart';
import '../rs_category/rs_category_view.dart';
import 'controller_online_learn.dart';

class LearnPage extends StatelessWidget {
  String title;

  LearnPage({super.key, this.title = "Online Learn"});

  @override
  Widget build(BuildContext context) {
    Get.put(LearnController());
    return _LearnPageState(title: title);
  }
}

class _LearnPageState extends GetView<LearnController> {
  String title;

  _LearnPageState({this.title = "Online Learn"});

  @override
  Widget build(BuildContext context) {
    // controller.getDeviceInfo();
    // controller.loadSubject();
    return Obx(
      () => Scaffold(
        backgroundColor: RSColor.primary,
        appBar: CbtAppBar(
          title: title,
          onBackData: () {
            Get.back();
          },
        ),
        body: controller.isTv.value
            ? Center(
                child: Column(
                  children: [
                    Visibility(
                      visible: true,
                      child: Row(
                        children: [
                          const SizedBox(width: 10),
                          InkWell(
                            borderRadius: BorderRadius.circular(6),
                            child: Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              color: RSColor.medieum,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: RSText(
                                  controller.categoryName.value.isEmpty
                                      ? "Category"
                                      : controller.categoryName.value,
                                  style: TStyle.f12_B.styleWith(
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                            onTap: () => {
                              Get.to(()=>CategoryView())!.then(
                                (value) async => {
                                  controller.booksList.value.clear(),
                                  await controller.setUserDetails(),
                                  await controller.loadSubject(),
                                  // await controller.loadSubject(),
                                },
                              ),
                            },
                          ),
                          const SizedBox(width: 10),
                          Visibility(
                            visible: true,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(6),
                              child: Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                color: RSColor.medieum,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: RSText(
                                    "Class ${controller.className.value}",
                                    style: TStyle.f12_B.styleWith(
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                              ),
                              onTap: () => {
                                Get.to(ClassesView())!.then(
                                  (value) async => {
                                    controller.booksList.value.clear(),
                                    await controller.setUserDetails(),
                                    await controller.loadSubject(),
                                    // await controller.loadSubject(),
                                  },
                                ),
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: homeBody(
                        controller.booksList.value,
                        controller.bannerList.value,
                        context,
                      ),
                    ),
                  ],
                ),
              )
            : Center(
                child: Column(
                  children: [
                    Visibility(
                      visible: true,
                      child: Row(
                        children: [
                          TextButton(
                            child: Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                              color: RSColor.dark,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: RSText(
                                  controller.categoryName.value.isEmpty
                                      ? "Category"
                                      : controller.categoryName.value,
                                  style: TStyle.f10_B.styleWith(
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            onPressed: () => {
                              Get.to(()=>CategoryView())!.then(
                                (value) async => {
                                  controller.booksList.value.clear(),
                                  await controller.setUserDetails(),
                                  await controller.loadSubject(),
                                  // await controller.loadSubject(),
                                },
                              ),
                            },
                          ),
                          Visibility(
                            visible: true,
                            child: TextButton(
                              child: Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                color: RSColor.dark,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: RSText(
                                    "Class ${controller.className.value}",
                                    style: TStyle.f10_B.styleWith(
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                              onPressed: () => {
                                Get.to(ClassesView())!.then(
                                  (value) async => {
                                    controller.booksList.value.clear(),
                                    await controller.setUserDetails(),
                                    await controller.loadSubject(),
                                    // await controller.loadSubject(),
                                  },
                                ),
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: homeBody(
                        controller.booksList.value,
                        controller.bannerList.value,
                        context,
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget homeBody(
    List<BooksData?> booksData,
    List<String?> bannerResponse,
    BuildContext context,
  ) {
    return Container(
      child:
          GetPlatform.isWeb ||
              GetPlatform.isDesktop ||
              GetPlatform.isWindows ||
              controller.isTv.value
          ? _web(booksData, bannerResponse, context)
          : _mobile(booksData, bannerResponse, context),
    );
  }

  Widget _web(
    List<BooksData?> homeData,
    List<String?> bannerResponse,
    BuildContext context,
  ) {
    return Column(
      children: [
        Expanded(
          flex: 1,
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: Obx(
                  () => controller.booksList.isEmpty
                      ? Column(
                          children: [
                            Expanded(
                              flex: 1,
                              child: AppLottie.emp_d.build(height: 200),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10.0),
                              child: EmoticonsView(
                                text:
                                    "Please wait for select category and class",
                                button: InkWell(
                                  borderRadius: BorderRadius.circular(6),
                                  child: Card(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    color: RSColor.medieum,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: RSText(
                                        "Select",
                                        style: TStyle.f12_B.styleWith(
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                  onTap: () => {
                                    Get.to(()=>CategoryView())!.then(
                                      (value) async => {
                                        controller.booksList.value.clear(),
                                        await controller.setUserDetails(),
                                        await controller.loadSubject(),
                                        // await controller.loadSubject(),
                                      },
                                    ),
                                  },
                                ),
                              ),
                            ),
                          ],
                        )
                      : _GridItems(homeData, controller, mainMenuName: ""),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _mobile(
    List<BooksData?> homeData,
    List<String?> bannerResponse,
    BuildContext context,
  ) {
    return Column(
      children: [
        Expanded(
          flex: 1,
          child: Column(
            children: [
              Expanded(
                flex: 1,
                child: Obx(
                  () => controller.booksList.isEmpty
                      ? Column(
                          children: [
                            Expanded(
                              flex: 1,
                              child: AppLottie.emp_d.build(height: 200),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10.0),
                              child: EmoticonsView(
                                text:
                                    "Please wait for select category and class",
                                button: TextButton(
                                  child: Card(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    color: RSColor.primary,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: RSText(
                                        "Select",
                                        style: TStyle.f10_B.styleWith(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                  onPressed: () => {
                                    Get.to(()=>CategoryView())!.then(
                                      (value) async => {
                                        controller.booksList.value.clear(),
                                        await controller.setUserDetails(),
                                        await controller.loadSubject(),
                                        // await controller.loadSubject(),
                                      },
                                    ),
                                  },
                                ),
                              ),
                            ),
                          ],
                        )
                      : _GridItems(homeData, controller, mainMenuName: ""),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _GridItems extends StatelessWidget {
  List<BooksData?> booksList;
  int? gridCount;
  int? menuMainIndex;
  bool? gradientCard;
  String mainMenuName;
  LearnController homeController;

  _GridItems(this.booksList, this.homeController, {this.mainMenuName = ""});

  @override
  Widget build(BuildContext context) {
    // final isTablet = CBOResponsive.isTablet(context);
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      scrollDirection: Axis.vertical,
      itemCount: booksList.length,
      gridDelegate:
         ReoSparkSize.getWeb()?const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            )
          : const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
      itemBuilder: (BuildContext context, int childIndex) {
        final phMenu = booksList[childIndex];
        return GestureDetector(
          onTap: () => homeController.openMenu(phMenu!),
          child: card3Count(childIndex, context),
        );
      },
    );
  }

  Widget card3Count(int index, BuildContext context) {
    return Card(
      elevation: 4,
      color: RSColor.medieum,
      shadowColor: RSColor.cbtPrimarColor,
      child: booksList[index]!.prURL!.isEmpty
          ? Image.asset(RSIMethod.logo, height: 250)
          : ClipRRect(
              child: CachedNetworkImage(
                imageUrl:booksList[index]!.prURL!.contains("http")? booksList[index]!.prURL!:RSUrls.cbtBaseUrl(booksList[index]!.prURL!),
                imageBuilder: (context, imageProvider) => Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: imageProvider,
                      fit: BoxFit.fill,
                      // colorFilter:
                      //     ColorFilter.mode(Colors.red.shade50, BlendMode.colorBurn),
                    ),
                  ),
                ),
                height: 200,
                placeholder: (context, url) =>
                    const Center(child: CircularProgressIndicator()),
                errorWidget: (context, url, error) =>
                    Image.asset(RSIMethod.cbtLogo, height: 250),
                fit: BoxFit.cover,
                //        fit: widget.imageHeight > 0 ? BoxFit.cover : BoxFit.fitWidth,
              ),
            ),
    );
  }
}
