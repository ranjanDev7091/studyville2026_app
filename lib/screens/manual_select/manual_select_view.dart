import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constant/rs_c.dart';
import '../../constant/rs_u.dart';
import '../../model/category_model.dart';
import '../../model/rs_books_model.dart';
import '../../widget/rs_t_i_b.dart';
import '../../widget/styles/rs_style.dart';
import '../rc_book_click_master/books_click_event_binding.dart';
import '../rc_book_click_master/books_click_event_controller.dart';
import '../rc_book_click_master/books_click_event_view.dart';
import 'manual_select_controller.dart';

class ManualSelectView extends GetView<ManualSelectController> {
  const ManualSelectView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F1E8),
      body: SafeArea(
        child: Column(
          children: [
            _header(),
            const SizedBox(height: 20),
            _searchBox(),
            const SizedBox(height: 20),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 18),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "SERIES SHELF",
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2,
                    color: Color(0xff97A2BF)
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            Expanded(
              child: Stack(
                children: [
                  Obx(() {
                    if (controller.isLoading.value) {
                      return Center(child: CircularProgressIndicator(color: RSColor.primary,));
                    }

                    if (controller.filteredList.isEmpty) {
                      return Center(child: RSText("No Series Found"));
                    }

                    return GridView.builder(
                      padding: const EdgeInsets.all(18),
                      itemCount: controller.filteredList.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: .82,
                          ),
                      itemBuilder: (context, index) {
                        final item = controller.filteredList[index];

                        return InkWell(
                          borderRadius: BorderRadius.circular(30),
                          onTap: () async {
                            await controller.selectSeries(item);
                            showGradeBottomSheet(context, item, controller);
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: const Color(0xffF4D58D),
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xffE0A11A).withOpacity(.25),
                                  blurRadius: 12,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(.15),
                                  borderRadius: BorderRadius.circular(25),
                                  border: Border.all(
                                    color: const Color(0xffEFD48A),
                                    width: 2,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    const SizedBox(height: 10),

                                    Expanded(
                                      child: Container(
                                        margin: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            18,
                                          ),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            18,
                                          ),
                                          child: CachedNetworkImage(
                                            imageUrl: item.prIcon ?? "",

                                            fit: BoxFit.cover,
                                            width: double.infinity,

                                            placeholder: (_, __) =>
                                                Center(
                                                  child:
                                                      CircularProgressIndicator(color: RSColor.primary,
                                                        strokeWidth: 2,
                                                      ),
                                                ),

                                            errorWidget: (_, __, ___) => Icon(
                                              Icons.auto_stories_rounded,
                                              size: 60,
                                                color: RSColor.primary
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),

                                    const SizedBox(height: 12),

                                    Container(
                                      height: 42,
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      child: Center(
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                          ),
                                          child: Text(
                                            item.prName ?? "",
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w800,
                                              color: Color(0xff333333),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),

                                    const SizedBox(height: 10),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  }),

                  Positioned(
                    bottom: 15,
                    left: 0,
                    right: 0,
                    child: AnimatedBuilder(
                      animation: controller.animation,
                      builder: (_, child) {
                        return Transform.translate(
                          offset: Offset(0, controller.animation.value),
                          child: child,
                        );
                      },
                      // child: Center(
                      //   child: Image.asset(
                      //     "assets/images/Compass.png",
                      //     height: 70,
                      //   ),
                      // ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
            colors: [RSColor.primary, const Color(0xffD69A1E)]
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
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
              child: Icon(Icons.arrow_back,color: Colors.white ),
            ),
          ),
          SizedBox(width: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: RSText(
              "Setup Workshop 🛠️",
              style: TStyle.f20_B.styleWith(
                color: RSColor.white,
                fontWeight: FontWeight.w800,
                //fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _searchBox() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: TextField(
        controller: controller.searchController,
        cursorColor: RSColor.primary,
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
        ),
      ),
    );
  }
}

void showGradeBottomSheet(
  BuildContext context,
  CategoryModel series,
  ManualSelectController controller,
) {
  final showGradeList = true.obs;

  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) {
      return Container(
        height: Get.height * .85,
        decoration: const BoxDecoration(
          color: Color(0xffF5F1E8),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(35),
            topRight: Radius.circular(35),
          ),
        ),
        child: Obx(
          () => Column(
            children: [
              const SizedBox(height: 12),

              Container(
                width: 60,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),

              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: InkWell(
                        onTap: () => Get.back(),
                        child: Container(
                          height: 68,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  RSColor.primary,
                                  Color(0xffE8A500),
                                ],
                              ),
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: RSColor.primary.withOpacity(.25),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                height: 38,
                                width: 38,
                                decoration: BoxDecoration(
                                  color: Colors.white24,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  Icons.menu_book_rounded,
                                  color: Colors.white,
                                )
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    RSText(
                                      "Series",
                                      style: TStyle.f12_B.styleWith(
                                        color: RSColor.white.withOpacity(.7),
                                      ),
                                    ),
                                    RSText(
                                      series.prName ?? "",
                                      maxLine: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TStyle.f14_B.styleWith(
                                        color: RSColor.white,
                                        fontWeight: FontWeight.w700,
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

                    const SizedBox(width: 10),

                    Expanded(
                      child: InkWell(
                        onTap: () {
                          showGradeList.value = true;
                        },
                        child: Container(
                          height: 68,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                                color: const Color(0xffEFE5CF)
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(.05),
                                blurRadius: 10,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              RSText(
                                "Class",
                                style: TStyle.f12_B.styleWith(
                                  color: const Color(0xffC78C00)
                                ),
                              ),
                              const SizedBox(height: 4),
                              RSText(
                                controller.selectedClass.value?.prName ?? "--",
                                maxLine: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TStyle.f14_B.styleWith(
                                  color: RSColor.primary,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              if (showGradeList.value)
                Column(
                  children: [
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 18),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "GRADE",
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: Color(0xff97A2BF),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    SizedBox(
                      height: 250,
                      child: controller.isClassLoading.value
                          ? Center(child: CircularProgressIndicator(color: RSColor.primary,))
                          : controller.classList.isEmpty
                          ? const Center(child: Text("No Class Found"))
                          : GridView.builder(
                              padding: const EdgeInsets.all(15),
                              itemCount: controller.classList.length,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 4,
                                    crossAxisSpacing: 12,
                                    mainAxisSpacing: 12,
                                    childAspectRatio: 2.7,
                                  ),
                              itemBuilder: (_, index) {
                                final grade = controller.classList[index];

                                final selected =
                                    controller.selectedClass.value == grade;

                                return InkWell(
                                  onTap: () async {
                                    await controller.selectClass(grade);
                                    showGradeList.value = false;
                                  },
                                  // child: AnimatedContainer(
                                  //   duration: const Duration(milliseconds: 300),
                                  //   decoration: BoxDecoration(
                                  //     color: selected
                                  //         ?  RSColor.primary
                                  //         : Colors.white,
                                  //     borderRadius: BorderRadius.circular(18),
                                  //   ),
                                  //   child: Center(
                                  //      child: Text(
                                  //     grade.prName ?? "",
                                  //     maxLines: 1,
                                  //     overflow: TextOverflow.ellipsis,
                                  //     style: TextStyle(
                                  //       color: selected
                                  //           ? Colors.white
                                  //           : const Color(0xffC78C00),
                                  //       fontWeight: FontWeight.w700,
                                  //     ),
                                  //
                                  //   ),
                                  //   ),
                                  // ),

                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    decoration: BoxDecoration(
                                      color: selected
                                          ? RSColor.primary
                                          : Colors.white,

                                      border: Border.all(
                                        color: selected
                                            ? RSColor.primary
                                            : const Color(0xffEFE5CF),
                                        width: 1.5,
                                      ),

                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                    child: Center(
                                      child: Text(
                                        grade.prName ?? "",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: selected
                                              ? Colors.white
                                              : const Color(0xffC78C00),
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ),

                                );
                              },
                            ),
                    ),
                  ],
                ),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 18),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "CLASS CONTENT",
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Expanded(
                child: controller.isBookLoading.value
                    ? Center(child: CircularProgressIndicator(color: RSColor.primary,))
                    : controller.booksList.isEmpty
                    ? const Center(child: Text("Select Class"))
                    : GridView.builder(
                        padding: const EdgeInsets.all(18),
                        itemCount: controller.booksList.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 14,
                              mainAxisSpacing: 14,
                              childAspectRatio: .72,
                            ),
                        itemBuilder: (_, index) {
                          final book = controller.booksList[index];

                          return _bookCard(book);
                        },
                      ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

Widget _bookCard(BooksData book) {
  final imageUrl = (book.prURL ?? "").contains("http")
      ? (book.prURL ?? "")
      : RSUrls.cbtBaseUrl(book.prURL ?? "");

  return InkWell(
    borderRadius: BorderRadius.circular(30),
    onTap: () async {
      if (Get.isRegistered<BookClickEventController>()) {
        Get.delete<BookClickEventController>(force: true);
      }

      await Future.delayed(const Duration(milliseconds: 100));

      await Get.to(
        () => BookClickEvent(book),
        binding: BookClickEventBinding(),
        preventDuplicates: false,
      );

      if (Get.isRegistered<BookClickEventController>()) {
        Get.delete<BookClickEventController>(force: true);
      }
    },
    child: Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Color(0xffF4D58D),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: const Color(0xffEFD48A),
          width: 4,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: const Color(0xffEFD48A),
                  width: 2,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: imageUrl.isEmpty
                    ? Container(
                        color: Colors.white,
                        child: const Icon(Icons.menu_book_rounded, size: 50),
                      )
                    : CachedNetworkImage(
                        imageUrl: imageUrl,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        placeholder: (_, __) => Center(
                          child: CircularProgressIndicator(color:RSColor.primary,strokeWidth: 2),
                        ),
                        errorWidget: (_, __, ___) => Container(
                          color: Colors.white,
                          child: const Icon(Icons.broken_image, size: 45),
                        ),
                      ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              book.prName ?? "",
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
            ),
          ),

          const SizedBox(height: 8),

          Container(
            height: 38,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                RSColor.primary,
                const Color(0xffE8A500)]),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.rocket_launch, color: Colors.white, size: 16),
                const SizedBox(width: 6),
                const Text(
                  "EXPLORE",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
