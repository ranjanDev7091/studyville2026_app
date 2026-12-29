import 'package:studyville/screens/classes/classes_view.dart';
import 'package:studyville/screens/rs_category/rs_category_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_draggable_gridview/flutter_draggable_gridview.dart';
import 'package:get/get.dart';
import '../../constant/rs_c.dart';
import '../../db/cache/preference_handler.dart';
import '../../utils/rs_s_s.dart';
import '../../widget/rs_app_bar.dart';
import '../../widget/rs_t_i_b.dart';
import 'rc_category_item.dart';

class CategoryView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Get.put(CategoryController());
    return _CategoryView();
  }
}

class _CategoryView extends GetView<CategoryController> {
  @override
  Widget build(BuildContext context) {
    controller.loadCategory();
    return Obx(
      () => controller.isLoading.value
          ? Scaffold(
              backgroundColor:RSColor.primary,
              appBar: CbtAppBar(
                title: "Category",
                onBackData: () {
                  Get.back();
                },
              ),

              body: Container(
                child: Center(
                  child: SizedBox(
                    height: 30,
                    width: 30,
                    child: CircularProgressIndicator(),
                  ),
                ),
              ),
            )
          : Scaffold(
              backgroundColor: RSColor.primary,
              appBar: CbtAppBar(
                title: "Category",
                onBackData: () {
                  Get.back();
                },
              ),
              floatingActionButton: FloatingActionButton(
                onPressed: () {
                  Get.back();
                  // }
                },
                backgroundColor: RSColor.primary,
                child: const Icon(Icons.cancel, color: Colors.white),
              ),
              body: Container(
                child: Column(
                  children: [
                    Expanded(flex: 1, child: Obx(() => categoryList())),
                  ],
                ),
              ),
            ),
    );
  }

  Widget categoryList() {
    List<DraggableGridItem> listOfDraggableGridItem = List.empty(
      growable: true,
    );
    final ScrollController scrollController = ScrollController();
    double savedOffset = 0.0;

    controller.categoryList.value.forEach((element) {
      listOfDraggableGridItem.addAll([
        DraggableGridItem(
          child: GestureDetector(
            onTap: () async {
              await prefHandler.setCategoryId(element.prCategoryId.toString());
              // await prefHandler.setCategoryId("17");
              await prefHandler.setCategoryName(element.prName!);
              Get.to(ClassesView(category_id: element.prCategoryId!))?.then(
                (value) => {
                  if (value == "SELECTED") {Get.back()},
                },
              );
            },
            child: SizedBox(
              height: 200,
              child: CategoryItem(
                post: element,
                controller: controller,
                isSelectedPosition: controller.isSelectedPosition.value,
              ),
            ),
          ),
          isDraggable: false,
        ),
      ]);
    });

    return Expanded(
      child: DraggableGridViewBuilder(
        controller: scrollController,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount:ReoSparkSize.getWeb()?4: 1,
          childAspectRatio: ReoSparkSize.getWeb()
              ? 2 > 1
                    ? Get.size.width / (Get.size.height / 1.8)
                    : false
                    ? Get.size.width / (Get.size.height / 15)
                    : Get.size.width / (Get.size.height / 5.8)
              : Get.size.width / (Get.size.height / 5.8),
        ),
        children: listOfDraggableGridItem,
        isOnlyLongPress: false,
        dragCompletion:
            (
              List<DraggableGridItem> list,
              int beforeIndex,
              int afterIndex,
            ) async {
              await listOfDraggableGridItem
                ..clear()
                ..addAll(list);
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (scrollController.hasClients) {
                  final maxExtent = scrollController.position.maxScrollExtent;
                  final offset = savedOffset.clamp(0.0, maxExtent);
                  scrollController.animateTo(
                    offset,
                    duration: const Duration(milliseconds: 100),
                    curve: Curves.easeOut,
                  );
                }
              });
            },
        dragFeedback: (List<DraggableGridItem> list, int index) {
          return SizedBox(
            height: 150,
            width: 200,
            child: Center(
              child: RSText(controller.categoryList.value[index].prName!),
            ),
          );

          // return SizedBox();
        },
        dragStarted: () {
          // Save current offset before drag starts
          if (scrollController.hasClients) {
            savedOffset = scrollController.offset;
          }
        },
        dragPlaceHolder: (List<DraggableGridItem> list, int index) {
          return PlaceHolderWidget(child: Container(color: RSColor.white));
        },
      ),
    );

    // return Column(
    //   children: [
    //     Expanded(
    //       child: GridView.builder(
    //         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    //           crossAxisCount: 2,
    //           childAspectRatio: Get.width > 1000 ? 8 / 2 : 6 / 2,
    //         ),
    //         itemCount: controller.categoryList.length,
    //         itemBuilder: (context, index) =>
    //             GestureDetector(
    //               onTap: () async {
    //                 await prefHandler.setCategoryId(
    //                   controller.categoryList.value[index].prCategoryId.toString(),
    //                 );
    //                 await prefHandler.setCategoryName(
    //                     controller.categoryList.value[index].prName!);
    //                 Get.to(
    //                   ClassesView(
    //                     category_id:
    //                     controller.categoryList.value![index].prCategoryId!,
    //                   ),
    //                 )?.then(
    //                       (value) =>
    //                   {
    //                     if (value == "SELECTED") {Get.back()},
    //                   },
    //                 );
    //               },
    //               child: Obx(
    //                     () =>
    //                     SizedBox(
    //                       height: 200,
    //                       child: CategoryItem(
    //                         post: controller.categoryList[index],
    //                         controller: controller,
    //                         index: index,
    //                         isSelectedPosition: controller.isSelectedPosition
    //                             .value,
    //                       ),
    //                     ),
    //               ),
    //             ),
    //       ),
    //     ),
    //   ],
    // );
  }
}
