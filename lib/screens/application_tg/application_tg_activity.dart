import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:collection';
import '../../constant/rs_c.dart';
import '../../model/category_model.dart';
import '../../widget/rs_t_i_b.dart';
import '../../widget/styles/rs_style.dart';
import 'application_tg_controller.dart';
import '../../constant/rs_c.dart';
import '../../model/category_model.dart';
import '../../widget/rs_t_i_b.dart';
import '../../widget/styles/rs_style.dart';
import 'application_tg_controller.dart';

class AllContentView extends StatelessWidget {

  AllContentView({super.key});

  // final controller =
  // Get.put(ApplicationTgController());

  final controller =
  Get.isRegistered<ApplicationTgController>()

      ? Get.find<ApplicationTgController>()

      : Get.put(ApplicationTgController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      const Color(0xffFFF8E8),

      body: SafeArea(

        child: Column(

          children: [


            Container(

              padding:
              const EdgeInsets.all(20),

              decoration:
              BoxDecoration(

                gradient:
                LinearGradient(

                  colors: [
                    RSColor.primary,
                    const Color(0xffE8A500),
                  ],
                ),

                borderRadius:
                const BorderRadius.only(

                  bottomLeft:
                  Radius.circular(30),

                  bottomRight:
                  Radius.circular(30),
                ),
              ),

              child: Row(

                children: [


                  InkWell(

                    onTap: () {

                      Get.back();
                    },

                    borderRadius:
                    BorderRadius.circular(15),

                    child: Container(

                      height: 45,
                      width: 45,

                      decoration:
                      BoxDecoration(

                        color: Colors.white24,

                        borderRadius:
                        BorderRadius.circular(15),
                      ),

                      child: const Icon(

                        Icons.arrow_back,

                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(width:15),

                  const Expanded(

                    child: Text(

                      "All Content 📚",

                      textAlign:
                      TextAlign.center,

                      style: TextStyle(

                        color:
                        Colors.white,

                        fontSize: 24,

                        fontWeight:
                        FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height:20),


            Padding(

              padding:
              const EdgeInsets.symmetric(
                  horizontal:18),

              child: TextField(

                onChanged:
                controller.onCategorySearch,
                cursorColor: RSColor.primary,
                // InputDecoration(
                //
                //   hintText:
                //   "Search Series",
                //
                //   prefixIcon:
                //   Icon(
                //     Icons.search,color: RSColor.primary,
                //   ),
                //
                //   filled:true,
                //
                //   fillColor:
                //   Colors.white,
                //
                //   enabledBorder: OutlineInputBorder(
                //     borderRadius: BorderRadius.circular(20),
                //     borderSide: BorderSide(
                //       color: Color(0xffEFD48A),
                //     ),
                //   ),
                // ),

                decoration: InputDecoration(
                hintText: "Search magic...",
                prefixIcon: Icon(
                  Icons.search,
                  color: RSColor.primary,
                ),
                filled: true,
                fillColor: RSColor.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),

              ),
            ),

            const SizedBox(height:20),


            Expanded(

              child: Obx(() {

                if (controller.isLoading.value) {

                  return Center(

                    child:
                    CircularProgressIndicator(color: RSColor.primary,),
                  );
                }

                return GridView.builder(

                  padding:
                  const EdgeInsets.all(
                      16),

                  itemCount:
                  controller.filteredCategory.length,

                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(

                    crossAxisCount: 2,

                    crossAxisSpacing: 16,

                    mainAxisSpacing: 16,

                    childAspectRatio: .78,
                  ),

                  itemBuilder:
                      (_, index) {

                    final CategoryModel item =
                    controller.filteredCategory[index];

                    final color = const Color(0xffF4D58D);

                    return InkWell(


                      onTap: () {

                        print("CATEGORY TAP");

                        print("IS DIALOG OPEN => ${Get.isDialogOpen}");

                        if(Get.isDialogOpen == true){
                          Get.back();
                        }

                        Get.to(
                              ()=>SeriesBooksView(
                            category: item,
                          ),
                        );
                      },

                      borderRadius:
                      BorderRadius.circular(
                          30),

                      child: Container(

                        padding:
                        const EdgeInsets.all(8),

                        decoration:
                        BoxDecoration(

                          color: color,

                          borderRadius:
                          BorderRadius.circular(
                              30),

                          boxShadow: [

                            BoxShadow(

                              color:
                              Colors.black
                                  .withOpacity(.08),

                              blurRadius: 10,

                              offset:
                              const Offset(0,4),
                            ),
                          ],
                        ),

                        child: Column(

                          children: [

                            Expanded(

                              child: Container(

                                padding:
                                const EdgeInsets.all(16),

                                decoration:
                                BoxDecoration(

                                  borderRadius:
                                  BorderRadius.circular(
                                      24),

                                  border: Border.all(

                                    color:
                                    Colors.white70,

                                    width: 2,
                                  ),
                                ),

                                child: Center(

                                  child:
                                  item.prIcon != null &&
                                      item.prIcon!
                                          .isNotEmpty

                                      ? Image.network(

                                    item.prIcon!,

                                    fit:
                                    BoxFit.contain,
                                  )

                                      : const Icon(

                                    Icons.menu_book_rounded,

                                    size: 60,

                                    color:
                                    Colors.white,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height:10),

                            Container(

                              width:
                              double.infinity,

                              padding:
                              const EdgeInsets.symmetric(

                                vertical: 12,
                              ),

                              decoration:
                              BoxDecoration(

                                color:
                                Colors.white,

                                borderRadius:
                                BorderRadius.circular(
                                    18),
                              ),

                              child: Text(

                                item.prName ?? "",

                                textAlign:
                                TextAlign.center,

                                maxLines: 1,

                                overflow:
                                TextOverflow.ellipsis,

                                style:
                                const TextStyle(

                                  fontWeight:
                                  FontWeight.w700,

                                  fontSize: 16,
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
            ),
          ],
        ),
      ),
    );
  }
}



class SeriesBooksView extends StatefulWidget {

  final CategoryModel category;

  const SeriesBooksView({

    super.key,

    required this.category,
  });

  @override
  State<SeriesBooksView> createState() =>
      _SeriesBooksViewState();
}

class _SeriesBooksViewState
    extends State<SeriesBooksView> {

  final controller =
  Get.find<ApplicationTgController>();

  @override
  void initState() {

    super.initState();

    controller.onCategorySelected(
      widget.category.prCategoryId,
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      const Color(0xffF5F1E8),
      body: SafeArea(

        child: Column(

          children: [


            Container(

              padding:
              const EdgeInsets.all(20),

              decoration:
              BoxDecoration(

                gradient:
                LinearGradient(

                  colors: [

                    RSColor.primary,
                    const Color(0xffE8A500),
                  ],
                ),

                borderRadius:
                const BorderRadius.only(

                  bottomLeft:
                  Radius.circular(30),

                  bottomRight:
                  Radius.circular(30),
                ),
              ),

              child: Row(

                children: [

                  InkWell(

                    onTap: (){
                      Get.back();
                    },

                    child: Container(

                      height:45,
                      width:45,

                      decoration:
                      BoxDecoration(

                        color:
                        Colors.white24,

                        borderRadius:
                        BorderRadius.circular(
                            15),
                      ),

                      child:
                      const Icon(
                        Icons.arrow_back,
                        color:
                        Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(width:25),

                  Container(

                    height: 58,
                    width: 58,

                    padding: const EdgeInsets.all(2),

                    decoration: BoxDecoration(

                      color: Colors.white,

                      borderRadius: BorderRadius.circular(16),

                      border: Border.all(
                        color: const Color(0xffF4D58D),
                        width: 2,
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xffE0A11A).withOpacity(.20),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),

                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        "assets/images/web-studyville-logo.png",
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  SizedBox(width:15),

                  Expanded(

                    child: RSText(
                      "StudyVille",
                      style: TStyle.f24_R.styleWith(
                        color: RSColor.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height:20),


            Padding(

              padding:
              const EdgeInsets.symmetric(
                  horizontal:18),

              child: TextField(

                onChanged:
                controller.onSearchChanged,
                cursorColor: RSColor.primary,
                // InputDecoration(
                //
                //   hintText:
                //   "Find magic...",
                //   prefixIcon: Icon(
                //   Icons.search,
                //   color: RSColor.primary,
                // ),
                //
                //   filled:true,
                //
                //   fillColor:
                //   Colors.white,
                //
                //   enabledBorder: OutlineInputBorder(
                //     borderRadius: BorderRadius.circular(20),
                //     borderSide: BorderSide(
                //       color: Color(0xffEFD48A),
                //     ),
                //   ),
                // ),
                decoration: InputDecoration(
                  hintText: "Search magic...",
                  prefixIcon: Icon(
                    Icons.search,
                    color: RSColor.primary,
                  ),
                  filled: true,
                  fillColor: RSColor.white,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),

              ),
            ),

            const SizedBox(height:15),

            Padding(

              padding:
              const EdgeInsets.symmetric(
                  horizontal:20),

              child: Row(

                children: [


                  Expanded(

                    flex: 2,

                    child: InkWell(

                      onTap: () {

                        Get.bottomSheet(

                          Container(

                            padding:
                            const EdgeInsets.all(18),

                            decoration: const BoxDecoration(

                              color: Color(0xffFFF8E8),

                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(25),
                              ),

                              border: Border(
                                top: BorderSide(
                                  color: Color(0xffEFD48A),
                                  width: 2,
                                ),
                              ),
                            ),

                            child: Obx(() {

                              return ListView.separated(

                                shrinkWrap: true,

                                itemCount:
                                controller.categoryList.length,

                                separatorBuilder:
                                    (_, __) =>
                                        Divider(
                                          color: Color(0xffEFD48A),
                                        ),

                                itemBuilder:
                                    (_, index) {

                                  final item =
                                  controller.categoryList[index];

                                  return ListTile(

                                    leading:
                                    item.prIcon != null &&
                                        item.prIcon!.isNotEmpty

                                        ? CircleAvatar(

                                      backgroundImage:
                                      NetworkImage(
                                        item.prIcon!,
                                      ),
                                    )

                                        : CircleAvatar(
                                      backgroundColor: const Color(0xffFFF4D6),
                                      child: Icon(
                                        Icons.menu_book_rounded,
                                        color: RSColor.primary,
                                      ),
                                    ),

                                    // title: Text(
                                    //   item.prName ?? "",
                                    // ),

                                    title: Text(
                                      item.prName ?? "",
                                      style: TextStyle(
                                        color: RSColor.cboPrimaryDark,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),


                                    trailing:
                                    controller.selectedCategoryId.value ==
                                        item.prCategoryId

                                        ? Icon(

                                      Icons.check_circle,

                                     color: RSColor.primary,
                                    )

                                        : null,

                                    onTap: () async {

                                      Get.back();

                                      await controller
                                          .onCategorySelected(
                                        item.prCategoryId,
                                      );
                                    },
                                  );
                                },
                              );
                            }),
                          ),
                        );
                      },

                      child: Container(

                        padding:
                        const EdgeInsets.symmetric(

                          horizontal:20,
                          vertical:10,
                        ),

                        decoration: BoxDecoration(

                          color: const Color(0xffFFF8E8),

                          border: Border.all(
                            color: const Color(0xffEFD48A),
                            width: 1.5,
                          ),

                          borderRadius: BorderRadius.circular(10),

                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xffE0A11A).withOpacity(.12),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),

                        child: Row(

                          children: [

                            const Text(
                              "📚",
                            ),

                            const SizedBox(width:10),

                            Expanded(

                              child: Obx(() {

                                final item =
                                controller.categoryList
                                    .firstWhereOrNull(

                                      (e) =>
                                  e.prCategoryId ==
                                      controller.selectedCategoryId.value,
                                );

                                return Text(

                                  item?.prName ??
                                      "Series",

                                  overflow:
                                  TextOverflow.ellipsis,

                                  style:
                                  TextStyle(

                                    color:
                                    RSColor.primary,

                                    fontWeight:
                                    FontWeight.w700,
                                  ),
                                );
                              }),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),


                  const SizedBox(width:15),

                  Expanded(

                    child: InkWell(

                      onTap: () {

                        Get.bottomSheet(

                          Container(

                            padding: const EdgeInsets.all(18),

                            decoration: BoxDecoration(

                              color: const Color(0xffFFF8E8),

                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(25),
                              ),

                              border: const Border(
                                top: BorderSide(
                                  color: Color(0xffEFD48A),
                                  width: 2,
                                ),
                              ),
                            ),

                            child: Obx(() {

                              return ListView.separated(

                                shrinkWrap: true,

                                itemCount: controller.classList.length,

                                separatorBuilder: (_, __) => const Divider(
                                  color: Color(0xffEFD48A),
                                ),

                                itemBuilder: (_, index) {

                                  final item = controller.classList[index];

                                  return ListTile(

                                    tileColor: Colors.transparent,

                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),

                                    title: Text(

                                      item.prName ?? "",

                                      style: TextStyle(
                                        color: RSColor.cboPrimaryDark,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),

                                    trailing:
                                    controller.selectedClassId.value ==
                                        item.prClassId

                                        ? Icon(
                                      Icons.check_circle,
                                      color: RSColor.primary,
                                    )

                                        : null,

                                    onTap: () async {

                                      Get.back();

                                      await controller.onClassSelected(
                                        item.prClassId,
                                      );
                                    },
                                  );
                                },
                              );
                            }),
                          ),
                        );
                      },

                      child: Container(

                        padding: const EdgeInsets.symmetric(
                          vertical: 10,
                        ),

                        decoration: BoxDecoration(

                          color: const Color(0xffFFF8E8),

                          border: Border.all(
                            color: const Color(0xffEFD48A),
                            width: 1.5,
                          ),

                          borderRadius: BorderRadius.circular(10),

                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xffE0A11A).withOpacity(.12),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),

                        child: Center(

                          child: Obx(() {

                            final item =
                            controller.classList.firstWhereOrNull(

                                  (e) =>
                              e.prClassId ==
                                  controller.selectedClassId.value,
                            );

                            return Text(

                              item?.prName ?? "Class",

                              style: TextStyle(
                                color: RSColor.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            );
                          }),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height:15),



            Container(

              height: 60,

              margin:
              const EdgeInsets.symmetric(
                  horizontal:17),


              decoration: BoxDecoration(

                color: const Color(0xffEFD48A),

                borderRadius:
                BorderRadius.circular(15),

                boxShadow: [

                  BoxShadow(

                    color:
                    const Color(0xffE0A11A).withOpacity(.25),

                    blurRadius: 8,

                    offset:
                    const Offset(0, 2),
                  ),
                ],
              ),

              child: Obx(() {

                return Row(

                  children: [


                    Expanded(

                      child: InkWell(

                        onTap: () {

                          controller.onTabChange(0);
                        },

                        borderRadius:
                        BorderRadius.circular(15),

                        child: AnimatedContainer(

                          duration:
                          const Duration(
                              milliseconds: 250),

                          padding:
                          const EdgeInsets.symmetric(
                            vertical: 10,
                          ),

                          decoration: BoxDecoration(

                            gradient:
                            controller.selectedTab.value == 0

                                ? LinearGradient(
                              colors: [
                                RSColor.primary,
                                const Color(0xffE8A500),
                              ],
                            )

                                : null,

                            color:
                            controller.selectedTab.value != 0
                                ? Colors.white
                                : null,

                            borderRadius:
                            BorderRadius.circular(15),
                          ),

                          child: Column(

                            mainAxisAlignment:
                            MainAxisAlignment.center,

                            mainAxisSize:
                            MainAxisSize.min,

                            children: [

                              Icon(

                                Icons.animation,

                                size: 20,

                                color:
                                controller.selectedTab.value == 0
                                    ? Colors.white
                                    : Colors.grey,
                              ),


                              Text(

                                "Animation",

                                style: TextStyle(

                                  fontSize: 12,

                                  fontWeight:
                                  FontWeight.w600,

                                  color:
                                  controller.selectedTab.value == 0
                                      ? Colors.white
                                      : Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 8),

                    Expanded(

                      child: InkWell(

                        onTap: () {

                          controller.onTabChange(1);
                        },

                        borderRadius:
                        BorderRadius.circular(14),

                        child: AnimatedContainer(

                          duration:
                          const Duration(
                              milliseconds: 250),

                          padding:
                          const EdgeInsets.symmetric(
                            vertical: 10,
                          ),

                          decoration: BoxDecoration(

                            gradient:
                            controller.selectedTab.value == 1

                                ? LinearGradient(

                              colors: [

                                RSColor.primary,
                                const Color(0xffE8A500),
                              ],
                            )

                                : null,

                            color:
                            controller.selectedTab.value != 1
                                ? Colors.white
                                : null,

                            borderRadius:
                            BorderRadius.circular(14),
                          ),

                          child: Column(

                            mainAxisAlignment:
                            MainAxisAlignment.center,

                            mainAxisSize:
                            MainAxisSize.min,

                            children: [

                              Icon(

                                Icons.menu_book_rounded,

                                size: 20,

                                color:
                                controller.selectedTab.value == 1
                                    ? Colors.white
                                    : Colors.grey,
                              ),


                              Text(

                                "Flipbook",

                                style: TextStyle(

                                  fontSize: 12,

                                  fontWeight:
                                  FontWeight.w600,

                                  color:
                                  controller.selectedTab.value == 1
                                      ? Colors.white
                                      : Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 8),


                    Expanded(

                      child: InkWell(

                        onTap: () {

                          controller.onTabChange(2);
                        },

                        borderRadius:
                        BorderRadius.circular(14),

                        child: AnimatedContainer(

                          duration:
                          const Duration(
                              milliseconds: 250),

                          padding:
                          const EdgeInsets.symmetric(
                            vertical: 10,
                          ),

                          decoration: BoxDecoration(

                            gradient:
                            controller.selectedTab.value == 2

                                ? LinearGradient(

                              colors: [

                                RSColor.primary,
                                const Color(0xffE8A500),
                              ],
                            )

                                : null,

                            color:
                            controller.selectedTab.value != 2
                                ? Colors.white
                                : null,

                            borderRadius:
                            BorderRadius.circular(14),
                          ),

                          child: Column(

                            mainAxisAlignment:
                            MainAxisAlignment.center,

                            mainAxisSize:
                            MainAxisSize.min,

                            children: [

                              Icon(

                                Icons.groups_rounded,

                                size: 20,

                                color:
                                controller.selectedTab.value == 2
                                    ? Colors.white
                                    : Colors.grey,
                              ),


                              Text(

                                "TG",

                                style: TextStyle(

                                  fontSize: 12,

                                  fontWeight:
                                  FontWeight.w600,

                                  color:
                                  controller.selectedTab.value == 2
                                      ? Colors.white
                                      : Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ),

            const SizedBox(height:10),


            Expanded(

              child: Obx(() {

                if (controller.isLoading.value) {

                  return Center(

                    child:
                    CircularProgressIndicator(color: RSColor.primary,),
                  );
                }

                if (controller.filtered.isEmpty) {

                  return const Center(

                    child: Text(

                      "No Books Found",

                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                }

                return GridView.builder(

                  padding:
                  const EdgeInsets.all(16),

                  itemCount:
                  controller.filtered.length,

                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(

                    crossAxisCount: 2,

                    crossAxisSpacing: 15,

                    mainAxisSpacing: 15,

                    childAspectRatio: .58,
                  ),

                  itemBuilder:
                      (_, index) {
                    final book =
                    controller.filtered[index];

                    bool isAvailable = false;


                    if(controller.selectedTab.value == 0){

                      isAvailable =
                          book.hasAnimation ?? false;
                    }

                    else if(controller.selectedTab.value == 1){

                      isAvailable =
                          book.hasFlipbook ?? false;
                    }

                    else {

                      isAvailable =
                          book.hasTg ?? false;
                    }



                    return Container(

                      decoration:
                      BoxDecoration(

                        color: const Color(0xffFFF8E8),

                        border: Border.all(
                          color: const Color(0xffEFD48A),
                          width: 2,
                        ),

                        borderRadius:
                        BorderRadius.circular(30),

                        boxShadow: [

                          BoxShadow(

                            color:
                            const Color(0xffE0A11A).withOpacity(.25),

                            blurRadius: 10,

                            offset:
                            const Offset(0, 4),
                          )
                        ],
                      ),

                      child: Column(

                        children: [


                          Expanded(

                            child: Container(

                              margin:
                              const EdgeInsets.all(10),

                              decoration:
                              BoxDecoration(

                                borderRadius:
                                BorderRadius.circular(24),

                                color:
                                Color(0xffFFF4D6)
                              ),

                              child: ClipRRect(

                                borderRadius:
                                BorderRadius.circular(24),

                                child: book.prIcon != null &&
                                    book.prIcon!.isNotEmpty

                                    ? Image.network(

                                  book.prIcon!,

                                  width:
                                  double.infinity,

                                  fit:
                                  BoxFit.cover,

                                  errorBuilder:
                                      (_, __, ___) {

                                    return Center(

                                      child: Icon(

                                        Icons.menu_book_rounded,

                                        size: 60,

                                        color:
                                        RSColor.primary
                                      ),
                                    );
                                  },
                                )

                                    : Center(

                                  child: Icon(

                                    Icons.menu_book_rounded,

                                    size: 60,

                                    color: RSColor.primary,
                                  ),
                                ),
                              ),
                            ),
                          ),


                          Padding(

                            padding:
                            const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),

                            child: Text(

                              book.prName ?? "",

                              maxLines: 2,

                              overflow:
                              TextOverflow.ellipsis,

                              textAlign:
                              TextAlign.center,
                              style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: RSColor.cboPrimaryDark,
                        ),
                            )

                          ),

                          const SizedBox(height: 12),

                          // =====================================
                          // BUTTONS
                          // =====================================

                          Padding(

                            padding:
                            const EdgeInsets.only(

                              left: 10,
                              right: 10,
                              bottom: 10,
                            ),

                            child: Row(

                              children: [


                                Expanded(

                                  child: InkWell(

                                    onTap: () {

                                      if(!isAvailable){

                                        Get.snackbar(

                                          "Soon",

                                          "Content not available",
                                        );

                                        return;
                                      }

                                      controller
                                          .onUpdateListClick(

                                        index,

                                        isView: true,
                                      );
                                    },

                                    borderRadius:
                                    BorderRadius.circular(16),

                                    child: Container(

                                      height: 48,

                                      decoration:
                                      BoxDecoration(

                                        color:

                                        isAvailable

                                            ? const Color(0xffFFF4D6)

                                            : Colors.grey.shade300,

                                        borderRadius:
                                        BorderRadius.circular(16),
                                      ),

                                      child:  Column(

                                        mainAxisAlignment:
                                        MainAxisAlignment.center,

                                        children: [

                                          Icon(

                                            // Icons.visibility_rounded,

                                            controller.selectedTab.value == 0

                                                ? Icons.play_circle_fill_rounded

                                                : controller.selectedTab.value == 2

                                                ? Icons.groups_rounded

                                                : Icons.visibility_rounded,

                                            size: 18,

                                            color:
                                            RSColor.cboPrimaryDark
                                          ),

                                          SizedBox(height: 2),
                                      Text(

                                        !isAvailable

                                            ? "Soon"

                                            : controller.selectedTab.value == 0

                                            ? "Watch"

                                            : controller.selectedTab.value == 2

                                            ? "Open TG"

                                            : "View",)
                                        ],
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 10),


                                Expanded(

                                  child: InkWell(

                                    onTap: () {

                                      controller
                                          .onUpdateListClick(
                                        index,
                                      );
                                    },

                                    borderRadius:
                                    BorderRadius.circular(16),

                                    child: Container(

                                      height: 48,

                                      decoration:
                                      BoxDecoration(

                                        gradient:
                                      isAvailable

                                      ? LinearGradient(
                                        colors: [
                                          RSColor.primary,
                                          RSColor.cboPrimaryDark,
                                        ],
                                      )

                            : LinearGradient(

                        colors: [

                        Colors.grey.shade400,

                        Colors.grey.shade500,
                        ],
                        ),


                                        borderRadius:
                                        BorderRadius.circular(16),
                                      ),

                                      child: Column(

                                        mainAxisAlignment:
                                        MainAxisAlignment.center,

                                        children: [

                                          Icon(

                                            Icons.download_rounded,

                                            size: 18,

                                            color:
                                            Colors.white,
                                          ),

                                          SizedBox(height: 2),

                                          Text(


                                            "Download",

                                            style: TextStyle(

                                              fontSize: 10,

                                              fontWeight:
                                              FontWeight.w700,

                                              color:
                                              Colors.white,
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              }),
            )

          ],
        ),
      ),
    );
  }
}



class PdfViewPage extends StatefulWidget {
  final String url;
  final String title;

  const PdfViewPage({
    super.key,
    required this.url,
    required this.title,
  });

  @override
  State<PdfViewPage> createState() => _PdfViewPageState();
}

class _PdfViewPageState extends State<PdfViewPage> {
  bool isPageLoading = true;

  @override
  Widget build(BuildContext context) {
    final cleanUrl = widget.url.trim();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xff735CFF),
        title: Text(
          widget.title,
          style: const TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          InAppWebView(
            initialUrlRequest: URLRequest(
              url: WebUri(cleanUrl),
            ),
            initialUserScripts: UnmodifiableListView<UserScript>([
              UserScript(
                source: """
                  try {
                    delete window.flutter_inappwebview;
                  } catch (e) {}
                """,
                injectionTime: UserScriptInjectionTime.AT_DOCUMENT_START,
              ),
            ]),
            initialSettings: InAppWebViewSettings(
              javaScriptEnabled: true,
              domStorageEnabled: true,
              databaseEnabled: true,
              clearCache: true,
              cacheMode: CacheMode.LOAD_NO_CACHE,
              userAgent:
              "Mozilla/5.0 (Linux; Android 14; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36",
              mediaPlaybackRequiresUserGesture: false,
              allowsInlineMediaPlayback: true,
              useShouldOverrideUrlLoading: true,
              useOnDownloadStart: true,
              javaScriptCanOpenWindowsAutomatically: true,
            ),
            onLoadStart: (controller, url) {
              debugPrint("WEBVIEW LOADING => $url");
            },
            onLoadStop: (controller, url) {
              debugPrint("WEBVIEW LOADED => $url");
              if (mounted) {
                setState(() {
                  isPageLoading = false;
                });
              }
            },
            shouldOverrideUrlLoading: (controller, navigationAction) async {
              final uri = navigationAction.request.url;
              if (uri != null &&
                  (uri.scheme == 'whatsapp' ||
                      uri.scheme == 'tel' ||
                      uri.scheme == 'mailto')) {
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                }
                return NavigationActionPolicy.CANCEL;
              }
              return NavigationActionPolicy.ALLOW;
            },
            onDownloadStartRequest: (controller, downloadRequest) async {
              final downloadUrl = downloadRequest.url;
              if (await canLaunchUrl(downloadUrl)) {
                await launchUrl(
                  downloadUrl,
                  mode: LaunchMode.externalApplication,
                );
              }
            },
          ),
          if (isPageLoading)
            const Center(
              child: CircularProgressIndicator(
                color: Color(0xff735CFF),
              ),
            ),
        ],
      ),
    );
  }
}
